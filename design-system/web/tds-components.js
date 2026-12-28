/* TDS Web Components 0.2.0 candidate. Framework-free helpers for HTML, JS and Apps Script. */
(function (global) {
  "use strict";

  function setButtonLoading(button, loading, label) {
    if (!(button instanceof HTMLButtonElement)) {
      throw new TypeError("setButtonLoading expects an HTMLButtonElement.");
    }

    if (loading) {
      if (!button.hasAttribute("data-tds-original-label")) {
        button.setAttribute("data-tds-original-label", button.textContent || "");
        button.setAttribute("data-tds-original-disabled", String(button.disabled));
      }
      button.textContent = label || "Working…";
      button.disabled = true;
      button.setAttribute("aria-busy", "true");
      return;
    }

    var originalLabel = button.getAttribute("data-tds-original-label");
    if (originalLabel !== null) button.textContent = originalLabel;
    var originallyDisabled = button.getAttribute("data-tds-original-disabled") === "true";
    button.removeAttribute("data-tds-original-label");
    button.removeAttribute("data-tds-original-disabled");
    button.removeAttribute("aria-busy");
    button.disabled = originallyDisabled;
  }

  function toast(message, options) {
    var config = options || {};
    var duration = Number.isFinite(config.duration) ? config.duration : 4000;
    var type = ["success", "warning", "error", "info"].indexOf(config.type) >= 0
      ? config.type
      : "info";
    var region = document.querySelector(".tds-toast-region");

    if (!region) {
      region = document.createElement("div");
      region.className = "tds-toast-region";
      region.setAttribute("aria-live", type === "error" ? "assertive" : "polite");
      region.setAttribute("aria-atomic", "false");
      document.body.appendChild(region);
    }

    var item = document.createElement("div");
    item.className = "tds-toast";
    item.dataset.type = type;
    item.setAttribute("role", type === "error" ? "alert" : "status");
    var content = document.createElement("span");
    content.textContent = String(message);
    var dismiss = document.createElement("button");
    dismiss.type = "button";
    dismiss.className = "tds-toast-dismiss";
    dismiss.textContent = "×";
    dismiss.setAttribute("aria-label", "Dismiss notification");
    item.append(content, dismiss);
    region.appendChild(item);

    var close = function () {
      item.remove();
      if (!region.childElementCount) region.remove();
    };
    dismiss.addEventListener("click", close);
    if (duration > 0) global.setTimeout(close, duration);
    return { dismiss: close, element: item };
  }

  function confirm(options) {
    var config = options || {};
    if (typeof global.HTMLDialogElement === "undefined" ||
        typeof document.createElement("dialog").showModal !== "function") {
      return Promise.resolve(global.confirm(config.message || "Are you sure?"));
    }

    return new Promise(function (resolve) {
      var dialog = document.createElement("dialog");
      dialog.className = "tds-dialog";
      dialog.setAttribute("aria-labelledby", "tds-confirm-title");

      var title = document.createElement("h2");
      title.id = "tds-confirm-title";
      title.textContent = config.title || "Please confirm";
      var message = document.createElement("p");
      message.textContent = config.message || "Are you sure?";
      var actions = document.createElement("div");
      actions.className = "tds-dialog-actions";
      var cancel = document.createElement("button");
      cancel.type = "button";
      cancel.className = "tds-button tds-button--outline";
      cancel.textContent = config.cancelLabel || "Cancel";
      var accept = document.createElement("button");
      accept.type = "button";
      accept.className = "tds-button" +
        (config.destructive ? " tds-button--destructive" : "");
      accept.textContent = config.confirmLabel || "Confirm";

      actions.append(cancel, accept);
      dialog.append(title, message, actions);
      document.body.appendChild(dialog);

      var finish = function (result) {
        if (dialog.open) dialog.close();
        dialog.remove();
        resolve(result);
      };
      cancel.addEventListener("click", function () { finish(false); });
      accept.addEventListener("click", function () { finish(true); });
      dialog.addEventListener("cancel", function (event) {
        event.preventDefault();
        finish(false);
      });
      dialog.showModal();
      cancel.focus();
    });
  }

  function setFieldError(input, message) {
    if (!(input instanceof HTMLElement) || !input.matches("input, select, textarea")) {
      throw new TypeError("setFieldError expects an input, select or textarea.");
    }

    var id = input.id;
    if (!id) throw new Error("The control must have an id to associate its error.");
    var errorId = id + "-error";
    var error = document.getElementById(errorId);
    if (!error) {
      error = document.createElement("span");
      error.className = "tds-field-error";
      error.id = errorId;
      input.insertAdjacentElement("afterend", error);
    }
    error.textContent = String(message);
    input.setAttribute("aria-invalid", "true");
    var describedBy = (input.getAttribute("aria-describedby") || "")
      .split(/\s+/)
      .filter(Boolean)
      .filter(function (id) { return id !== errorId; });
    describedBy.push(errorId);
    input.setAttribute("aria-describedby", describedBy.join(" "));
  }

  function clearFieldError(input) {
    if (!(input instanceof HTMLElement) || !input.matches("input, select, textarea")) {
      throw new TypeError("clearFieldError expects an input, select or textarea.");
    }
    var errorId = input.id ? input.id + "-error" : "";
    var error = errorId ? document.getElementById(errorId) : null;
    if (error) error.remove();
    input.removeAttribute("aria-invalid");
    var describedBy = (input.getAttribute("aria-describedby") || "")
      .split(/\s+/)
      .filter(function (id) { return id && id !== errorId; });
    if (describedBy.length) {
      input.setAttribute("aria-describedby", describedBy.join(" "));
    } else {
      input.removeAttribute("aria-describedby");
    }
  }

  function validateFile(file, options) {
    if (!(file instanceof File)) {
      return { valid: false, error: "Choose a file before continuing." };
    }
    var config = options || {};
    if (Number.isFinite(config.maxBytes) && file.size > config.maxBytes) {
      return { valid: false, error: "The selected file exceeds the allowed size." };
    }
    var accepted = Array.isArray(config.accept) ? config.accept : [];
    var fileName = file.name.toLocaleLowerCase();
    var fileType = file.type.toLocaleLowerCase();
    if (accepted.length && !accepted.some(function (rule) {
      var normalized = String(rule).toLocaleLowerCase();
      if (normalized.charAt(0) === ".") return fileName.endsWith(normalized);
      if (normalized.slice(-2) === "/*") return fileType.indexOf(normalized.slice(0, -1)) === 0;
      return fileType === normalized;
    })) {
      return { valid: false, error: "The selected file type is not allowed." };
    }
    return { valid: true, file: file };
  }

  function initTabs(root) {
    var scope = root || document;
    scope.querySelectorAll('[data-tds-tabs]').forEach(function (tablist) {
      if (tablist.dataset.tdsInitialized === "true") return;
      var tabs = Array.from(tablist.querySelectorAll('[role="tab"]'));
      var panels = tabs.map(function (tab) {
        return document.getElementById(tab.getAttribute("aria-controls"));
      }).filter(Boolean);

      function activate(tab, moveFocus) {
        tabs.forEach(function (candidate) {
          var selected = candidate === tab;
          candidate.setAttribute("aria-selected", String(selected));
          candidate.tabIndex = selected ? 0 : -1;
          var panel = document.getElementById(candidate.getAttribute("aria-controls"));
          if (panel) panel.hidden = !selected;
        });
        if (moveFocus) tab.focus();
      }

      tabs.forEach(function (tab, index) {
        tab.addEventListener("click", function () { activate(tab, false); });
        tab.addEventListener("keydown", function (event) {
          var nextIndex = index;
          if (event.key === "ArrowRight") nextIndex = (index + 1) % tabs.length;
          else if (event.key === "ArrowLeft") nextIndex = (index - 1 + tabs.length) % tabs.length;
          else if (event.key === "Home") nextIndex = 0;
          else if (event.key === "End") nextIndex = tabs.length - 1;
          else return;
          event.preventDefault();
          activate(tabs[nextIndex], true);
        });
      });

      if (tabs.length) {
        var active = tabs.find(function (tab) {
          return tab.getAttribute("aria-selected") === "true";
        }) || tabs[0];
        activate(active, false);
      }
      tablist.dataset.tdsInitialized = "true";
      tablist.dataset.tdsPanelCount = String(panels.length);
    });
  }

  function runAppsScript(method) {
    var parameters = Array.prototype.slice.call(arguments, 1);
    if (!global.google || !global.google.script || !global.google.script.run) {
      return Promise.reject(new Error("google.script.run is unavailable in this page."));
    }
    if (typeof method !== "string" || !method) {
      return Promise.reject(new TypeError("An Apps Script server function name is required."));
    }

    return new Promise(function (resolve, reject) {
      var runner = global.google.script.run
        .withSuccessHandler(resolve)
        .withFailureHandler(reject);
      if (typeof runner[method] !== "function") {
        reject(new Error("Apps Script server function not found: " + method));
        return;
      }
      runner[method].apply(runner, parameters);
    });
  }

  function initSortableTables(root) {
    var scope = root || document;
    scope.querySelectorAll("[data-tds-sort]").forEach(function (control) {
      if (control.dataset.tdsSortInitialized === "true") return;
      control.addEventListener("click", function () {
        var table = control.closest("table");
        var body = table && table.tBodies[0];
        if (!body) return;
        var header = control.closest("th");
        if (!header) return;
        var index = Array.prototype.indexOf.call(header.parentElement.children, header);
        var ascending = header.getAttribute("aria-sort") !== "ascending";
        Array.from(header.parentElement.children).forEach(function (candidate) {
          candidate.setAttribute("aria-sort", "none");
        });
        header.setAttribute("aria-sort", ascending ? "ascending" : "descending");
        Array.from(body.rows).sort(function (left, right) {
          var a = left.cells[index] ? left.cells[index].textContent.trim() : "";
          var b = right.cells[index] ? right.cells[index].textContent.trim() : "";
          var aNumber = Number(a);
          var bNumber = Number(b);
          var comparison = a !== "" && b !== "" && Number.isFinite(aNumber) && Number.isFinite(bNumber)
            ? aNumber - bNumber
            : a.localeCompare(b, undefined, { numeric: true, sensitivity: "base" });
          return ascending ? comparison : -comparison;
        }).forEach(function (row) { body.appendChild(row); });
      });
      control.dataset.tdsSortInitialized = "true";
    });
  }

  function initPagination(root) {
    var scope = root || document;
    scope.querySelectorAll("[data-tds-pagination]").forEach(function (pager) {
      if (pager.dataset.tdsPaginationInitialized === "true") return;
      var table = document.getElementById(pager.dataset.tdsPagination);
      if (!table || !table.tBodies.length) return;
      var pageSize = Number(table.dataset.pageSize) || 10;
      var currentPage = 0;
      var search = Array.from(document.querySelectorAll("[data-table-filter]"))
        .find(function (candidate) {
          return candidate.dataset.tableFilter === table.id;
        });
      var status = pager.querySelector("[data-page-status]");
      var demo = table.closest(".portal-demo");
      var count = demo && demo.querySelector("[data-page-count]");
      var previous = pager.querySelector('[data-page="previous"]');
      var next = pager.querySelector('[data-page="next"]');

      function render() {
        var rows = Array.from(table.tBodies[0].rows);
        var query = search ? search.value.trim().toLocaleLowerCase() : "";
        var matches = rows.filter(function (row) {
          return row.textContent.toLocaleLowerCase().indexOf(query) >= 0;
        });
        var pageCount = Math.max(1, Math.ceil(matches.length / pageSize));
        currentPage = Math.min(Math.max(currentPage, 0), pageCount - 1);
        var first = currentPage * pageSize;
        var visible = new Set(matches.slice(first, first + pageSize));
        rows.forEach(function (row) { row.hidden = !visible.has(row); });
        if (status) status.textContent = "Page " + (currentPage + 1) + " of " + pageCount;
        if (count) count.textContent = matches.length + (matches.length === 1 ? " row" : " rows");
        if (previous) previous.disabled = currentPage === 0;
        if (next) next.disabled = currentPage >= pageCount - 1;
      }

      if (search) {
        search.addEventListener("input", function () {
          currentPage = 0;
          render();
        });
      }
      if (previous) previous.addEventListener("click", function () {
        currentPage -= 1;
        render();
      });
      if (next) next.addEventListener("click", function () {
        currentPage += 1;
        render();
      });
      pager.dataset.tdsPaginationInitialized = "true";
      render();
    });
  }

  function init(root) {
    initTabs(root);
    initSortableTables(root);
    initPagination(root);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", function () { init(); }, { once: true });
  } else {
    init();
  }

  global.TDSDesignSystem = Object.freeze({
    clearFieldError: clearFieldError,
    confirm: confirm,
    init: init,
    initPagination: initPagination,
    initTabs: initTabs,
    runAppsScript: runAppsScript,
    setButtonLoading: setButtonLoading,
    setFieldError: setFieldError,
    toast: toast,
    validateFile: validateFile
  });
})(window);
