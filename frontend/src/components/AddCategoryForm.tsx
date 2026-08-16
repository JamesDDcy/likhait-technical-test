/**
 * Form component for adding a new category
 */

import React from "react";
import { TextField, SelectBox, Button } from "../vibes";
import { createCategory } from "../services/api";
import { CATEGORY_EMOJIS } from "../constants/categoryEmojis";
import { useCategoryForm } from "../hooks/useCategoryForm";

interface AddCategoryFormProps {
  onCreated: () => void;
  onCancel?: () => void;
  submitLabel?: string;
}

export function AddCategoryForm({
  onCreated,
  onCancel,
  submitLabel = "Add Category",
}: AddCategoryFormProps) {
  const { formData, errors, isSubmitting, submitError, handleChange, handleSubmit } =
    useCategoryForm({
      onSubmit: async (data) => {
        await createCategory(data);
        onCreated();
      },
    });

  const formStyle: React.CSSProperties = {
    display: "flex",
    flexDirection: "column",
    gap: "1rem",
  };

  const buttonGroupStyle: React.CSSProperties = {
    display: "flex",
    gap: "0.5rem",
    marginTop: "0.5rem",
  };

  const errorTextStyle: React.CSSProperties = {
    color: "#d92d20",
    fontSize: "0.875rem",
  };

  const emojiOptions = Object.entries(CATEGORY_EMOJIS).map(([, emoji]) => ({
    value: emoji,
    label: emoji,
  }));

  return (
    <form onSubmit={handleSubmit} style={formStyle}>
      <TextField
        label="Name"
        type="text"
        placeholder="e.g. Groceries"
        value={formData.name}
        onChange={(e) => handleChange("name", e.target.value)}
        error={errors.name}
        fullWidth
        required
      />

      <SelectBox
        label="Emoji"
        options={emojiOptions}
        value={formData.emoji}
        onChange={(e) => handleChange("emoji", e.target.value)}
        error={errors.emoji}
        fullWidth
      />

      {submitError && <div style={errorTextStyle}>{submitError}</div>}

      <div style={buttonGroupStyle}>
        <Button
          type="submit"
          variant="primary"
          disabled={isSubmitting}
          fullWidth
        >
          {isSubmitting ? "Submitting..." : submitLabel}
        </Button>
        {onCancel && (
          <Button
            type="button"
            variant="secondary"
            onClick={onCancel}
            disabled={isSubmitting}
          >
            Cancel
          </Button>
        )}
      </div>
    </form>
  );
}
