(function () {
  "use strict";

  var themeButton = document.querySelector("[data-theme-toggle]");
  var themeModes = ["system", "light", "dark"];

  function applyTheme(mode) {
    document.documentElement.dataset.tdsTheme = mode;
    if (themeButton) {
      themeButton.textContent = "Appearance: " + mode.charAt(0).toUpperCase() + mode.slice(1);
      themeButton.setAttribute("aria-label", "Appearance mode: " + mode);
    }
  }

  if (themeButton) {
    var initialTheme = "system";
    try {
      var savedTheme = window.localStorage.getItem("tds-design-system-theme");
      if (themeModes.indexOf(savedTheme) >= 0) initialTheme = savedTheme;
    } catch (error) {
      TDSDesignSystem.toast("Theme preference storage is unavailable; this choice lasts for this visit.", { type: "info" });
    }
    applyTheme(initialTheme);
    themeButton.addEventListener("click", function () {
      var current = document.documentElement.dataset.tdsTheme || "system";
      var next = themeModes[(themeModes.indexOf(current) + 1) % themeModes.length];
      applyTheme(next);
      try {
        window.localStorage.setItem("tds-design-system-theme", next);
      } catch (error) {
        TDSDesignSystem.toast("Theme changed, but browser storage is unavailable.", { type: "info" });
      }
    });
  }

  document.querySelectorAll("[data-preview]").forEach(function (button) {
    button.addEventListener("click", function () {
      var preview = document.querySelector(".portal-preview");
      if (!preview) return;
      preview.dataset.tdsPreview = button.dataset.preview;
      document.querySelectorAll("[data-preview]").forEach(function (candidate) {
        candidate.setAttribute("aria-pressed", String(candidate === button));
      });
    });
  });

  document.querySelectorAll("[data-toast]").forEach(function (button) {
    button.addEventListener("click", function () {
      var kind = button.dataset.toast;
      var messages = {
        success: "Your changes were saved.",
        error: "The action failed. Your data was not changed.",
        info: "This is an informational message."
      };
      TDSDesignSystem.toast(messages[kind], { type: kind });
    });
  });

  document.querySelectorAll("[data-dialog-demo], [data-confirm-demo]").forEach(function (button) {
    button.addEventListener("click", async function () {
      var destructive = button.hasAttribute("data-confirm-demo");
      var accepted = await TDSDesignSystem.confirm({
        title: destructive ? "Delete this item?" : "Continue?",
        message: destructive
          ? "This example does not delete data. It demonstrates an explicit destructive confirmation."
          : "This example demonstrates a native dialog with a cancel action.",
        confirmLabel: destructive ? "Delete" : "Continue",
        destructive: destructive
      });
      if (accepted) TDSDesignSystem.toast("Confirmation accepted.", { type: "success" });
    });
  });

  document.querySelectorAll("[data-loading-demo]").forEach(function (button) {
    button.addEventListener("click", function () {
      TDSDesignSystem.setButtonLoading(button, true, "Working…");
      window.setTimeout(function () {
        TDSDesignSystem.setButtonLoading(button, false);
        TDSDesignSystem.toast("The sample action completed.", { type: "success" });
      }, 1200);
    });
  });

  var fileInput = document.getElementById("demo-file");
  var fileStatus = document.getElementById("file-status");
  if (fileInput && fileStatus) {
    fileInput.addEventListener("change", function () {
      var file = fileInput.files && fileInput.files[0];
      if (!file) {
        fileStatus.textContent = "No file selected. This demo only previews a local file name; it does not upload it.";
        return;
      }
      var result = TDSDesignSystem.validateFile(file, {
        accept: [".csv", ".pdf", "image/*"],
        maxBytes: 10 * 1024 * 1024
      });
      fileStatus.textContent = result.valid
        ? "Selected: " + file.name + ". The sample does not upload this file."
        : result.error;
    });
  }

  var saveButton = document.querySelector("[data-save-demo]");
  var saveState = document.getElementById("demo-save-state");
  if (saveButton && saveState) {
    saveButton.addEventListener("click", function () {
      TDSDesignSystem.setButtonLoading(saveButton, true, "Saving…");
      saveState.dataset.state = "saving";
      saveState.textContent = "Saving…";
      window.setTimeout(function () {
        saveState.dataset.state = "saved";
        saveState.textContent = "Saved just now";
        TDSDesignSystem.setButtonLoading(saveButton, false);
        TDSDesignSystem.toast("Demo save completed; no data was written.", { type: "success" });
      }, 900);
    });
  }

  var onboardingNext = document.querySelector("[data-onboarding-next]");
  if (onboardingNext) {
    var step = 1;
    onboardingNext.addEventListener("click", function () {
      var stepLabel = document.querySelector("[data-onboarding-step]");
      var title = document.querySelector("[data-onboarding-title]");
      var copy = document.querySelector("[data-onboarding-copy]");
      if (step === 1) {
        step = 2;
        stepLabel.textContent = "Step 2 of 2";
        title.textContent = "Try one guided task";
        copy.textContent = "Tours should point to real controls and never block normal navigation.";
        onboardingNext.textContent = "Finish";
      } else {
        step = 1;
        stepLabel.textContent = "Step 1 of 2";
        title.textContent = "Start with your workflow";
        copy.textContent = "Guided tours should be optional, keyboard-operable and dismissible.";
        onboardingNext.textContent = "Next";
        TDSDesignSystem.toast("Demo onboarding finished.", { type: "success" });
      }
    });
  }

  document.querySelectorAll("[data-copy-code]").forEach(function (button) {
    button.addEventListener("click", async function () {
      var code = button.parentElement.querySelector("pre code");
      if (!code || !navigator.clipboard) {
        TDSDesignSystem.toast("Clipboard access is unavailable. Select and copy the snippet instead.", { type: "warning" });
        return;
      }
      try {
        await navigator.clipboard.writeText(code.textContent);
        TDSDesignSystem.toast("Snippet copied.", { type: "success" });
      } catch (error) {
        TDSDesignSystem.toast("Could not copy the snippet. Select and copy it manually.", { type: "error" });
      }
    });
  });
})();
