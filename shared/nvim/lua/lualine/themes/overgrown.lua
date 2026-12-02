local c = {
  bg = "#0f1b28",
  bg_alt = "#0a131e",
  bg_soft = "#162636",
  fg = "#dbe1e5",
  fg_dim = "#a0b5c9",
  accent = "#65aacf",
  accent_2 = "#c7a3c9",
  accent_3 = "#8f96d6",
  accent_soft = "#b6d4c8",
  error = "#d9738a",
}

return {
  normal = {
    a = { fg = c.bg_alt, bg = c.accent, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_soft },
    c = { fg = c.fg, bg = c.bg },
  },
  insert = {
    a = { fg = c.bg_alt, bg = c.accent_soft, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_soft },
    c = { fg = c.fg, bg = c.bg },
  },
  visual = {
    a = { fg = c.bg_alt, bg = c.accent_2, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_soft },
    c = { fg = c.fg, bg = c.bg },
  },
  replace = {
    a = { fg = c.bg_alt, bg = c.error, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_soft },
    c = { fg = c.fg, bg = c.bg },
  },
  command = {
    a = { fg = c.bg_alt, bg = c.accent_3, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_soft },
    c = { fg = c.fg, bg = c.bg },
  },
  inactive = {
    a = { fg = c.fg_dim, bg = c.bg_soft, gui = "bold" },
    b = { fg = c.fg_dim, bg = c.bg_soft },
    c = { fg = c.fg_dim, bg = c.bg },
  },
}
