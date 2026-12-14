import { Outlet } from 'react-router-dom'
import { ListGadgetsProvider } from '@/contexts/ListGadgetsContext'
import { TaskBlockCountdownProvider } from '@/contexts/TaskBlockCountdownContext'
import { WorkspaceToolsProvider } from '@/contexts/WorkspaceToolsContext'
import { AgendaStartSoonHost } from '@/features/dashboard/AgendaStartSoonHost'
import { GoalAlarmHost } from '@/features/goals/GoalAlarmHost'
import { GoalSadPushHost } from '@/features/goals/GoalSadPushHost'
import { AlarmWakeHost } from '@/features/push/AlarmWakeHost'
import { NativeNotificationsHost } from '@/features/push/NativeNotificationsHost'
import { NotificationRouteHost } from '@/features/push/NotificationRouteHost'
import { RutinasPushHost } from '@/features/rutinas/RutinasPushHost'
import { AppUpdateBanner } from '@/features/pwa/AppUpdateBanner'
import { InstallBloomoraPrompt } from '@/features/pwa/InstallBloomoraPrompt'
import { DashboardShellNav } from '@/features/dashboard/DashboardShellNav'
import { FlashcardsPipProvider } from '@/features/flashcards/pip/FlashcardsPipContext'
import { FlashcardsPipHost } from '@/features/flashcards/pip/FlashcardsPipHost'
import { ListGadgetsHost } from '@/features/lists/ListGadgetsHost'
import { ProPaywallProvider } from '@/features/pro/ProPaywallContext'
import { WorkspaceToolsHost } from '@/features/workspace/WorkspaceToolsHost'
import { RequirePhone } from '@/layouts/RequirePhone'

/**
 * Shell for app routes con identificación por celular (sin Supabase Auth).
 * Nav/tabs compartidos en todo `/app`.
 */
export function AppLayout() {
  return (
    <div className="min-h-dvh bg-bloomora-snow">
      <TaskBlockCountdownProvider>
        <WorkspaceToolsProvider>
          <ListGadgetsProvider>
            <FlashcardsPipProvider>
              <ProPaywallProvider>
                <RequirePhone>
                  <NotificationRouteHost />
                  <DashboardShellNav />
                  <div className="app-shell-content">
                    <Outlet />
                  </div>
                  <WorkspaceToolsHost />
                  <ListGadgetsHost />
                  <FlashcardsPipHost />
                  <NativeNotificationsHost />
                  <AlarmWakeHost />
                  <AgendaStartSoonHost />
                  <GoalAlarmHost />
                  <GoalSadPushHost />
                  <RutinasPushHost />
                  <AppUpdateBanner />
                  <InstallBloomoraPrompt />
                </RequirePhone>
              </ProPaywallProvider>
            </FlashcardsPipProvider>
          </ListGadgetsProvider>
        </WorkspaceToolsProvider>
      </TaskBlockCountdownProvider>
    </div>
  )
}
