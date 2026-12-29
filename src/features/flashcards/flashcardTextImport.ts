import {
  FLASHCARD_CATEGORY_OPTIONS,
  FLASHCARD_CATEGORY_VALUES,
  isVerbsCategory,
  type FlashcardCategory,
} from "@/features/flashcards/flashcardCategories";
import {
  encodeVerbFormsToEnglishWord,
  primaryEnglishDisplay,
  VERB_FORMS_DELIMITER,
  type VerbForms,
} from "@/features/flashcards/verbFormsCodec";
import {
  FLASHCARD_NO_IMAGE_PLACEHOLDER,
  type EnglishFlashcard,
  type EnglishFlashcardInput,
} from "@/types/englishFlashcard";

const BLOCK_SEPARATOR = "---";
const KEY_LINE_RE = /^([A-Z][A-Z_]*)\s*:(.*)$/;

const IMPORT_KEYS = [
  "WORD",
  "CATEGORY",
  "VERB_FORMS",
  "PRONUNCIATION",
  "SHORT",
  "MEANING",
  "EXAMPLE_EN",
  "EXAMPLE_ES",
] as const;

type ImportKey = (typeof IMPORT_KEYS)[number];

type ImportBlock = {
  fields: Partial<Record<ImportKey, string>>;
  /** Más de un WORD en el mismo bloque: falta un separador entre tarjetas. */
  hasRepeatedWord: boolean;
};

export type FlashcardImportIssue = {
  /** Posición de la tarjeta en el texto (desde 1). */
  position: number;
  word: string;
  messages: string[];
};

export type FlashcardImportPreview = {
  total: number;
  ready: EnglishFlashcardInput[];
  errors: FlashcardImportIssue[];
  skipped: FlashcardImportIssue[];
};

export const FLASHCARD_IMPORT_EXAMPLE = `BLOOMORA FLASHCARDS v1
---
WORD: improve
CATEGORY: Verbs
VERB_FORMS: improve|improved|improved
PRONUNCIATION: /ɪmˈpruːv/
SHORT: mejorar
MEANING: Mejorar, hacer que algo sea mejor.
EXAMPLE_EN: I want to improve my English.
EXAMPLE_ES: Quiero mejorar mi inglés.
---`;

/**
 * Plantilla para copiar. Las instrucciones no usan el formato "CLAVE: valor" al
 * inicio de línea, así el parser las ignora si se pegan junto con las tarjetas.
 */
export const FLASHCARD_IMPORT_TEMPLATE = `Genera tarjetas de vocabulario en inglés con el formato exacto del ejemplo.
- Separa cada tarjeta con una línea que solo tenga tres guiones.
- Escribe cada dato en una sola línea, con la clave en mayúsculas.
- WORD y MEANING son obligatorias. Las demás claves son opcionales.
- CATEGORY debe ser una de estas opciones (${FLASHCARD_CATEGORY_OPTIONS.map((o) => o.value).join(", ")}).
- VERB_FORMS solo se usa con la categoría Verbs y lleva presente, pasado y participio separados por ${VERB_FORMS_DELIMITER}
- Responde solo con las tarjetas, sin texto adicional.

${FLASHCARD_IMPORT_EXAMPLE}
`;

function isImportKey(key: string): key is ImportKey {
  return (IMPORT_KEYS as readonly string[]).includes(key);
}

function parseBlocks(text: string): ImportBlock[] {
  const blocks: ImportBlock[] = [];
  let current: ImportBlock = { fields: {}, hasRepeatedWord: false };

  const closeBlock = () => {
    if (Object.keys(current.fields).length > 0) blocks.push(current);
    current = { fields: {}, hasRepeatedWord: false };
  };

  for (const rawLine of text.split(/\r\n|\r|\n/)) {
    const line = rawLine.trim();
    if (line === BLOCK_SEPARATOR) {
      closeBlock();
      continue;
    }
    const match = KEY_LINE_RE.exec(line);
    const key = match?.[1];
    if (!match || !key || !isImportKey(key)) continue;
    if (key === "WORD" && current.fields.WORD !== undefined) {
      current.hasRepeatedWord = true;
      continue;
    }
    current.fields[key] = (match[2] ?? "").trim();
  }
  closeBlock();

  return blocks;
}

function findCategory(value: string): FlashcardCategory | null {
  const wanted = value.toLowerCase();
  return (
    FLASHCARD_CATEGORY_VALUES.find((c) => c.toLowerCase() === wanted) ?? null
  );
}

function parseVerbForms(value: string): VerbForms | null {
  const parts = value.split(VERB_FORMS_DELIMITER).map((p) => p.trim());
  if (parts.length !== 3) return null;
  const [v1, v2, v3] = parts;
  if (!v1 || !v2 || !v3) return null;
  return { v1, v2, v3 };
}

/** Clave para comparar palabras; en verbos usa la forma en presente. */
function wordKey(englishWord: string, category: string | null): string {
  return primaryEnglishDisplay(englishWord, category).trim().toLowerCase();
}

function blockToInput(
  block: ImportBlock,
): { input: EnglishFlashcardInput } | { messages: string[] } {
  const { fields } = block;
  const messages: string[] = [];
  const word = fields.WORD ?? "";
  const meaning = fields.MEANING ?? "";

  if (block.hasRepeatedWord) {
    messages.push("Hay más de un WORD: falta una línea --- entre tarjetas");
  }
  if (!word) messages.push("Falta WORD");
  if (!meaning) messages.push("Falta MEANING");

  const category = fields.CATEGORY ? findCategory(fields.CATEGORY) : null;
  if (fields.CATEGORY && !category) {
    messages.push(`Categoría inválida: ${fields.CATEGORY}`);
  }

  let englishWord = word;
  if (isVerbsCategory(category) && fields.VERB_FORMS) {
    const forms = parseVerbForms(fields.VERB_FORMS);
    if (forms) englishWord = encodeVerbFormsToEnglishWord(forms);
    else messages.push("VERB_FORMS debe tener tres formas separadas por |");
  }

  if (messages.length > 0) return { messages };

  return {
    input: {
      englishWord,
      pronunciation: fields.PRONUNCIATION || null,
      shortMeaning: fields.SHORT || null,
      spanishMeaning: meaning,
      exampleEnglish: fields.EXAMPLE_EN || null,
      exampleSpanish: fields.EXAMPLE_ES || null,
      imageUrl: FLASHCARD_NO_IMAGE_PLACEHOLDER,
      category,
      entryMode: "full",
      isQuickDraft: false,
    },
  };
}

/** Lee el texto y separa las tarjetas en listas, con error y omitidas. */
export function buildFlashcardImportPreview(
  text: string,
  existingCards: EnglishFlashcard[],
): FlashcardImportPreview {
  const blocks = parseBlocks(text);
  const existingKeys = new Set(
    existingCards.map((c) => wordKey(c.englishWord, c.category)),
  );
  const importedKeys = new Set<string>();
  const preview: FlashcardImportPreview = {
    total: blocks.length,
    ready: [],
    errors: [],
    skipped: [],
  };

  blocks.forEach((block, index) => {
    const position = index + 1;
    const word = block.fields.WORD ?? "";
    const result = blockToInput(block);

    if ("messages" in result) {
      preview.errors.push({ position, word, messages: result.messages });
      return;
    }

    const key = wordKey(result.input.englishWord, result.input.category);
    if (existingKeys.has(key)) {
      preview.skipped.push({
        position,
        word,
        messages: ["Ya existe en tus flashcards"],
      });
      return;
    }
    if (importedKeys.has(key)) {
      preview.skipped.push({
        position,
        word,
        messages: ["Repetida en el texto"],
      });
      return;
    }

    importedKeys.add(key);
    preview.ready.push(result.input);
  });

  return preview;
}
