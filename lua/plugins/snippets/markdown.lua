local indent = "    "

return {
  s("todoq", {t({"> [!Todo]", "> "}), i(0)}),

  s("noteq", {t({"> [!Note]", "> "}), i(0)}),

  s("warnq", {t({"> [!Warning]", "> "}), i(0)}),

  s("whatq", {t({"> [What?]", "> "}), i(0)}),

  postfix(".pbb", {  -- bracket
    f(function(_, parent)
      return "(" .. parent.snippet.env.POSTFIX_MATCH .. ")"
    end, {}),
  }),

  postfix(".sbb", {  -- bracket
    f(function(_, parent)
      return "[" .. parent.snippet.env.POSTFIX_MATCH .. "]"
    end, {}),
  }),
  
  postfix(".cbb", {  -- bracket
    f(function(_, parent)
      return "{" .. parent.snippet.env.POSTFIX_MATCH .. "}"
    end, {}),
  }),

  s("todo", {t("- [ ] "), i(0)}),

  s("pbb", {
    t("\\left( "), i(0), t(" \\right)"),
  }),

  s("sbb", {
    t("\\left\\[ "), i(0), t(" \\right\\]"),
  }),

  s("cbb", {
    t("\\left\\{ "), i(0), t(" \\right\\}"),
  }),

  s("bali", {
    t({"\\begin{align}", indent}),
    i(0),
    t({"", "\\right{align}"}),
  }),

  s("4ali", {
    t({"$$", "\\begin{align}", indent}),
    i(0),
    t({"", "\\right{align}", "$$"}),
  }),

  s("qu", {t("\\quad"), i(0)}),

  s("txt", {t("\\text{"), i(0), t("}")}),

  s("hat", {t("\\hat{"), i(0), t("}")}),

  s("tilde", {t("\\tilde{"), i(0), t("}")}),

  s("bar", {t("\\bar{"), i(0), t("}")}),
}
