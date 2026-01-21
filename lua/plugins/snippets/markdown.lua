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

  postfix(".quote", {
    f(function(_, parent)
      return "`" .. parent.snippet.env.POSTFIX_MATCH .. "`"
    end, {}),
  }),

  s("todo", {t("- [ ] "), i(0)}),

  s("pbb", {t("\\left( "), i(0), t(" \\right)")}),
  s("sbb", {t("\\left\\[ "), i(0), t(" \\right\\]")}),
  s("cbb", {t("\\left\\{ "), i(0), t(" \\right\\}")}),

  s("44", {t({"$$", ""}), i(0), t({"", "$$"})}),

  s("bali", {
    t({"\\begin{align}", indent}),
    i(0),
    t({"", "\\end{align}"}),
  }),

  s("4ali", {
    t({"$$", "\\begin{align}", indent}),
    i(0),
    t({"", "\\end{align}", "$$"}),
  }),

  s("qu", {t("\\quad"), i(0)}),

  s("tt", {t("\\text{"), i(0), t("}")}),

  s("hat", {t("\\hat{"), i(0), t("}")}),
  s("tilde", {t("\\tilde{"), i(0), t("}")}),
  s("bar", {t("\\bar{"), i(0), t("}")}),

  s("frac", {t("\\frac{"), i(1), t("}{"), i(2), t("}"), i(0)}),

  s("sub", {t("\\subset"), i(0)}),
  s("sup", {t("\\supset"), i(0)}),
  s("cup", {t("\\cup"), i(0)}),
  s("cap", {t("\\cap"), i(0)}),

  s("lamda", {t("\\lambda"), i(0)}),
  s("alpha", {t("\\alpha"), i(0)}),
  s("beta", {t("\\beta"), i(0)}),
  s("gamma", {t("\\gamma"), i(0)}),
  s("delta", {t("\\delta"), i(0)}),
  s("epsilon", {t("\\epsilon"), i(0)}),
  s("varepsilon", {t("\\varepsilon"), i(0)}),
  s("zeta", {t("\\zeta"), i(0)}),
  s("eta", {t("\\eta"), i(0)}),
  s("theta", {t("\\theta"), i(0)}),
  s("vartheta", {t("\\vartheta"), i(0)}),
  s("iota", {t("\\iota"), i(0)}),
  s("kappa", {t("\\kappa"), i(0)}),
  s("lambda", {t("\\lambda"), i(0)}),
  s("mu", {t("\\mu"), i(0)}),
  s("nu", {t("\\nu"), i(0)}),
  s("xi", {t("\\xi"), i(0)}),
  s("omicron", {t("\\omicron"), i(0)}),
  s("pi", {t("\\pi"), i(0)}),
  s("varpi", {t("\\varpi"), i(0)}),
  s("rho", {t("\\rho"), i(0)}),
  s("varrho", {t("\\varrho"), i(0)}),
  s("sigma", {t("\\sigma"), i(0)}),
  s("varsigma", {t("\\varsigma"), i(0)}),
  s("tau", {t("\\tau"), i(0)}),
  s("upsilon", {t("\\upsilon"), i(0)}),
  s("phi", {t("\\phi"), i(0)}),
  s("varphi", {t("\\varphi"), i(0)}),
  s("chi", {t("\\chi"), i(0)}),
  s("psi", {t("\\psi"), i(0)}),
  s("omega", {t("\\omega"), i(0)}),
  s("txt", {t("\\text{"), i(0), t("}")}),
  s("mbf", {t("\\mathbf{"), i(0), t("}")}),
  s("mbb", {t("\\mathbb{"), i(0), t("}")}),
  s("mrm", {t("\\mathrm{"), i(0), t("}")}),
  s("mcal", {t("\\mathcal{"), i(0), t("}")}),
  s("mfrak", {t("\\mathfrak{"), i(0), t("}")}),

  s("sum", {t("\\sum"), i(0)}),
  s("int", {t("\\int_{"), i(1), t("}^{"), i(2), t("}"), i(0)}),
  s("dd", {t("\\mathrm{d}"), i(0)}),

  s("tp", {t("^\\mathrm{T}"), i(0)}),
  s("inv", {t("^{-1}"), i(0)}),

  s("der", {t("\\frac{\\mathrm{d}}{\\mathrm{d} "), i(1), t("}"), i(0)}),
  s("lder", {t("\\left. \\frac{\\mathrm{d}}{\\mathrm{d} "), i(1), t("} \\right|_{t=0}"), i(0)}),
  s("pder", {t("\\frac{\\partial}{\\partial "), i(1), t("}"), i(0)}),
  s("plder", {t("\\left. \\frac{\\partial}{\\partial "), i(1), t("} \\right|_{t=0}"), i(0)}),
  s("vder", {t("\\frac{\\delta}{\\delta "), i(1), t("}"), i(0)}),
  s("vlder", {t("\\left. \\frac{\\delta}{\\delta "), i(1), t("} \\right|_{t=0}"), i(0)}),

  s("ip", {t("\\left\\angle "), i(1), t(", "), i(2), t(" \\right\\angle"), i(0)}),
  s("norm", {t("||"), i(1), t("||"), i(0)}),
  s("sqrt", {t("\\sqrt{"), i(1), t("}"), i(0)}),
  s("root", {t("\\sqrt{"), i(1), t("}"), i(0)}),

  s("ts", {t("\\times"), i(0)}),
  s("cdot", {t("\\cdot"), i(0)}),
  s("dot", {t("\\dot{"), i(1), t("}"), i(0)}),

}

