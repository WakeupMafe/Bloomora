package co.bloomora.app

import android.content.Intent
import android.net.Uri
import androidx.activity.result.ActivityResultLauncher
import androidx.health.connect.client.HealthConnectClient
import androidx.health.connect.client.PermissionController
import androidx.health.connect.client.permission.HealthPermission
import androidx.health.connect.client.records.StepsRecord
import androidx.health.connect.client.request.AggregateRequest
import androidx.health.connect.client.time.TimeRangeFilter
import com.getcapacitor.JSObject
import com.getcapacitor.Plugin
import com.getcapacitor.PluginCall
import com.getcapacitor.PluginMethod
import com.getcapacitor.annotation.CapacitorPlugin
import java.time.Instant
import java.time.LocalDate
import java.time.ZoneId
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.cancel
import kotlinx.coroutines.launch

/** b22 · Lee los pasos de hoy desde Health Connect. Solo lectura y solo pasos. */
@CapacitorPlugin(name = "BloomoraHealth")
class BloomoraHealthPlugin : Plugin() {

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main)
    private val stepsPermission = HealthPermission.getReadPermission(StepsRecord::class)
    private var permissionLauncher: ActivityResultLauncher<Set<String>>? = null
    private var pendingPermissionCall: PluginCall? = null

    /** El launcher debe registrarse antes de que la actividad arranque; load() corre en onCreate. */
    override fun load() {
        permissionLauncher = bridge.registerForActivityResult(
            PermissionController.createRequestPermissionResultContract()
        ) { granted: Set<String> ->
            val call = pendingPermissionCall
            pendingPermissionCall = null
            call?.resolve(JSObject().put("granted", granted.contains(stepsPermission)))
        }
    }

    override fun handleOnDestroy() {
        scope.cancel()
        super.handleOnDestroy()
    }

    @PluginMethod
    fun getStatus(call: PluginCall) {
        runAsync(call, "No se pudo consultar Health Connect") {
            val availability = availability()
            val granted = availability == AVAILABLE && hasStepsPermission()
            call.resolve(
                JSObject()
                    .put("availability", availability)
                    .put("hasStepsPermission", granted)
            )
        }
    }

    @PluginMethod
    fun requestStepsPermission(call: PluginCall) {
        runAsync(call, "No se pudo pedir el permiso de pasos") {
            when (availability()) {
                UPDATE_REQUIRED -> {
                    openPlayStore()
                    call.resolve(JSObject().put("granted", false).put("openedStore", true))
                }
                AVAILABLE -> launchPermissionRequest(call)
                else -> call.reject("Health Connect no está disponible en este celular", "UNAVAILABLE")
            }
        }
    }

    @PluginMethod
    fun getTodaySteps(call: PluginCall) {
        runAsync(call, "No se pudieron leer los pasos de hoy") {
            if (availability() != AVAILABLE) {
                call.reject("Health Connect no está disponible en este celular", "UNAVAILABLE")
                return@runAsync
            }
            val zone = ZoneId.systemDefault()
            val today = LocalDate.now(zone)
            val start = today.atStartOfDay(zone).toInstant()
            val now = Instant.now()
            var steps = 0L
            if (now.isAfter(start)) {
                val response = client().aggregate(
                    AggregateRequest(
                        metrics = setOf(StepsRecord.COUNT_TOTAL),
                        timeRangeFilter = TimeRangeFilter.between(start, now)
                    )
                )
                steps = response[StepsRecord.COUNT_TOTAL] ?: 0L
            }
            call.resolve(JSObject().put("steps", steps).put("dateIso", today.toString()))
        }
    }

    @PluginMethod
    fun openHealthConnectSettings(call: PluginCall) {
        val candidates = listOfNotNull(
            Intent(HealthConnectClient.ACTION_HEALTH_CONNECT_SETTINGS),
            context.packageManager.getLaunchIntentForPackage(PROVIDER_PACKAGE)
        )
        if (candidates.any { tryStart(it) }) {
            call.resolve()
        } else {
            call.reject("No se pudo abrir Health Connect")
        }
    }

    private suspend fun launchPermissionRequest(call: PluginCall) {
        if (hasStepsPermission()) {
            call.resolve(JSObject().put("granted", true))
            return
        }
        val launcher = permissionLauncher
        if (launcher == null || pendingPermissionCall != null) {
            call.reject("Ya hay una solicitud de permiso en curso")
            return
        }
        pendingPermissionCall = call
        try {
            launcher.launch(setOf(stepsPermission))
        } catch (e: Exception) {
            pendingPermissionCall = null
            throw e
        }
    }

    private fun client(): HealthConnectClient = HealthConnectClient.getOrCreate(context)

    private suspend fun hasStepsPermission(): Boolean =
        client().permissionController.getGrantedPermissions().contains(stepsPermission)

    private fun availability(): String =
        when (HealthConnectClient.getSdkStatus(context, PROVIDER_PACKAGE)) {
            HealthConnectClient.SDK_AVAILABLE -> AVAILABLE
            HealthConnectClient.SDK_UNAVAILABLE_PROVIDER_UPDATE_REQUIRED -> UPDATE_REQUIRED
            else -> "unavailable"
        }

    private fun openPlayStore() {
        val store = Intent(
            Intent.ACTION_VIEW,
            Uri.parse("market://details?id=$PROVIDER_PACKAGE&url=healthconnect%3A%2F%2Fonboarding")
        ).setPackage("com.android.vending")
        val web = Intent(
            Intent.ACTION_VIEW,
            Uri.parse("https://play.google.com/store/apps/details?id=$PROVIDER_PACKAGE")
        )
        if (!tryStart(store) && !tryStart(web)) {
            throw IllegalStateException("No se pudo abrir Play Store")
        }
    }

    private fun tryStart(intent: Intent): Boolean =
        try {
            activity.startActivity(intent)
            true
        } catch (ignored: Exception) {
            false
        }

    /** Corre en el hilo principal; cualquier fallo se devuelve como rechazo de la llamada. */
    private fun runAsync(call: PluginCall, errorMessage: String, block: suspend () -> Unit) {
        scope.launch {
            try {
                block()
            } catch (e: CancellationException) {
                throw e
            } catch (e: SecurityException) {
                call.reject("Falta el permiso de pasos", "PERMISSION_DENIED", e)
            } catch (e: Exception) {
                call.reject(errorMessage, e)
            }
        }
    }

    private companion object {
        const val PROVIDER_PACKAGE = "com.google.android.apps.healthdata"
        const val AVAILABLE = "available"
        const val UPDATE_REQUIRED = "update_required"
    }
}
