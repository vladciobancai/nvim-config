return {
  {
    "babarot/backup.nvim",
    event = "BufWritePre",
    cmd = {
      "BackupList",
      "BackupClean",
      "BackupToggle",
      "BackupEnable",
      "BackupDisable",
      "BackupStatus",
    },
    keys = {
      { "<leader>B", "", desc = "+backups" },
      { "<leader>Bl", "<cmd>BackupList<cr>", desc = "List backups" },
      { "<leader>Bt", "<cmd>BackupToggle<cr>", desc = "Toggle backup" },
      { "<leader>Bs", "<cmd>BackupStatus<cr>", desc = "Backup status" },
      { "<leader>Bc", "<cmd>BackupClean<cr>", desc = "Clean old backups" },
    },
    opts = {
      enable = true,
      backup_dir = "~/.config/nvim/backups",
      dir_structure = "%Y/%m/%d",
      backup_ext = ".%H_%M_%S",
      exclude_patterns = {
        "%.git/",
        "/tmp/",
        "/node_modules/",
        "%.tmp$",
        "%.swp$",
        "%.config/nvim/backups/",
      },
      max_backups = 0,
      auto_clean = true,
      keep_days = 3,
      notify_on_backup = true,
    },
  },
}
