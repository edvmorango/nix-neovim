{ inputs }:
final: prev:
let
  mkNvimPlugin =
    src: pname:
    prev.pkgs.vimUtils.buildVimPlugin {
      inherit pname src;
      version = src.lastModifiedDate;
      doCheck = false;
    };

in
{
  nvimPlugins = {
    floatty-nvim = mkNvimPlugin inputs.floatty-nvim "floatty-nvim";
    smart-paste-nvim = mkNvimPlugin inputs.smart-paste-nvim "smart-paste-nvim";
    luxterm-nvim = mkNvimPlugin inputs.luxterm-nvim "luxterm-nvim";
    teide-nvim = mkNvimPlugin inputs.teide-nvim "teide-nvim";
    blink-cmp = prev.pkgs.vimPlugins.blink-cmp;
    rustaceanvim = prev.pkgs.vimPlugins.rustaceanvim;
    crates-nvim = prev.pkgs.vimPlugins.crates-nvim;
    toggle-term = prev.pkgs.vimPlugins.toggleterm-nvim;
    tla-nvim = mkNvimPlugin inputs.tla-nvim "tla-nvim";
    hover-nvim = mkNvimPlugin inputs.hover-nvim "hover-nvim";
    vague-nvim = mkNvimPlugin inputs.vague-nvim "vague-nvim";
    evergarden = mkNvimPlugin inputs.evergarden "evergarden";
    nvim-unception = mkNvimPlugin inputs.nvim-unception "nvim-unception";
    nvim-surround = mkNvimPlugin inputs.nvim-surround "nvim-surround";
    substitute-nvim = mkNvimPlugin inputs.substitute-nvim "substitute-nvim";
    luasnip = mkNvimPlugin inputs.luasnip "luasnip";
    nvim-notify = mkNvimPlugin inputs.nvim-notify "nvim-notify";
    nvim-jqx = mkNvimPlugin inputs.nvim-jqx "nvim-jqx";
    plenary-nvim = mkNvimPlugin inputs.plenary-nvim "plenary-nvim";
    nvim-cmp = mkNvimPlugin inputs.nvim-cmp "nvim-cmp";
    nui-nvim = mkNvimPlugin inputs.nui-nvim "nui-nvim";
    conform-nvim = mkNvimPlugin inputs.conform-nvim "conform-nvim";
    trouble-nvim = mkNvimPlugin inputs.trouble-nvim "trouble-nvim";
    eagle-nvim = mkNvimPlugin inputs.eagle-nvim "eagle-nvim";
    diagflow-nvim = mkNvimPlugin inputs.diagflow-nvim "diagflow-nvim";
    actions-preview-nvim = mkNvimPlugin inputs.actions-preview-nvim "actions-preview-nvim";
    nvim-spider = mkNvimPlugin inputs.nvim-spider "nvim-spider";
    nvim-rooter-lua = mkNvimPlugin inputs.nvim-rooter-lua "nvim-rooter-lua";
    nvim-context-vt = mkNvimPlugin inputs.nvim-context-vt "nvim-context-vt";
    fidget-nvim = mkNvimPlugin inputs.fidget-nvim "fidget-nvim";
    nvim-lsp-notify = mkNvimPlugin inputs.nvim-lsp-notify "nvim-lsp-notify";
    indent-blankline-nvim = mkNvimPlugin inputs.indent-blankline-nvim "indent-blankline-nvim";
    nvim-treesitter = mkNvimPlugin inputs.nvim-treesitter "nvim-treesitter";
    nvim-treesitter-parser-registry = mkNvimPlugin inputs.nvim-treesitter-parser-registry "nvim-treesitter-parser-registry";
    # Blood: tree-sitter parser (ABI 15, pre-generated parser.c in mirror repo)
    tree-sitter-blood = prev.pkgs.neovimUtils.grammarToPlugin (
      prev.pkgs.tree-sitter.buildGrammar {
        language = "blood";
        version = inputs.tree-sitter-blood.lastModifiedDate;
        src = inputs.tree-sitter-blood;
      }
    );
    # Blood: upstream nvim runtime (ftdetect, ftplugin, indent, nvim queries)
    blood-nvim = prev.pkgs.vimUtils.buildVimPlugin {
      pname = "blood-nvim";
      version = inputs.blood.lastModifiedDate;
      src = "${inputs.blood}/editors/nvim";
      doCheck = false;
    };
    markview-nvim = mkNvimPlugin inputs.markview-nvim "markview-nvim";
    noice-nvim = mkNvimPlugin inputs.noice-nvim "noice-nvim";
    nvim-metals = mkNvimPlugin inputs.nvim-metals "nvim-metals";
    cmp-nvim-lsp = mkNvimPlugin inputs.cmp-nvim-lsp "cmp-nvim-lsp";
    nvim-tree-lua = mkNvimPlugin inputs.nvim-tree-lua "nvim-tree-lua";
    nvim-web-devicons = mkNvimPlugin inputs.nvim-web-devicons "nvim-web-devicons";
    lualine-nvim = mkNvimPlugin inputs.lualine-nvim "lualine-nvim";
    lualine-lsp-progress = mkNvimPlugin inputs.lualine-lsp-progress "lualine-lsp-progress";
    cmp-luasnip = mkNvimPlugin inputs.cmp-luasnip "cmp-luasnip";
    inc-rename-nvim = mkNvimPlugin inputs.inc-rename-nvim "inc-rename-nvim";
    autoclose-nvim = mkNvimPlugin inputs.autoclose-nvim "autoclose-nvim";
    vim-rooter = mkNvimPlugin inputs.vim-rooter "vim-rooter";
    vim-scala = mkNvimPlugin inputs.vim-scala "vim-scala";
    hlargs-nvim = mkNvimPlugin inputs.hlargs-nvim "hlargs-nvim";
    scrollbar-nvim = mkNvimPlugin inputs.scrollbar-nvim "scrollbar-nvim";
    tidy-nvim = mkNvimPlugin inputs.tidy-nvim "tidy-nvim";
    nvim-nio = mkNvimPlugin inputs.nvim-nio "nvim-nio";
    neotest = mkNvimPlugin inputs.neotest "neotest";
    neotest-plenary = mkNvimPlugin inputs.neotest-plenary "neotest-plenary";
    neotest-scala = mkNvimPlugin inputs.neotest-scala "neotest-scala";
    onenord-nvim = mkNvimPlugin inputs.onenord-nvim "onenord-nvim";
    nvim-navic = mkNvimPlugin inputs.nvim-navic "nvim-navic";
    undotree = mkNvimPlugin inputs.undotree "undotree";
    nvim-scissors = mkNvimPlugin inputs.nvim-scissors "nvim-scissors";
    lspkind-nvim = mkNvimPlugin inputs.lspkind-nvim "lspkind-nvim";
    yankbank-nvim = mkNvimPlugin inputs.yankbank-nvim "yankbank-nvim";
    unicode-vim = mkNvimPlugin inputs.unicode-vim "unicode-vim";
    highlight-undo-nvim = mkNvimPlugin inputs.highlight-undo-nvim "highlight-undo-nvim";
    vim-cabalfmt = mkNvimPlugin inputs.vim-cabalfmt "vim-cabalfmt";
    telescope-nvim = mkNvimPlugin inputs.telescope-nvim "telescope-nvim";
    telescope-lsp-handlers-nvim = mkNvimPlugin inputs.telescope-lsp-handlers-nvim "telescope-lsp-handlers-nvim";
    telescope-media-files-nvim = mkNvimPlugin inputs.telescope-media-files-nvim "telescope-media-files-nvim";
    telescope-hoogle-nvim = mkNvimPlugin inputs.telescope-hoogle-nvim "telescope-hoogle-nvim";
    telescope-ui-select-nvim = mkNvimPlugin inputs.telescope-ui-select-nvim "telescope-ui-select-nvim";
    telescope-undo-nvim = mkNvimPlugin inputs.telescope-undo-nvim "telescope-undo-nvim";
    search-nvim = mkNvimPlugin inputs.search-nvim "search-nvim";
    easypick-nvim = mkNvimPlugin inputs.easypick-nvim "easypick-nvim";
    telescope-glyph-nvim = mkNvimPlugin inputs.telescope-glyph-nvim "telescope-glyph-nvim";
    telescope-symbols-nvim = mkNvimPlugin inputs.telescope-symbols-nvim "telescope-symbols-nvim";
    telescope-rooter-nvim = mkNvimPlugin inputs.telescope-rooter-nvim "telescope-rooter-nvim";
    mini-diff-nvim = mkNvimPlugin inputs.mini-diff-nvim "mini-diff-nvim";
  };
}
