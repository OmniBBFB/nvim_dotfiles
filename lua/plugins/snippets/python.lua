return {
  s("inm", fmt([[
  if __name__ == "__main__":
      <>
  ]],
  { i(1, "test_") },
  { delimiters = "<>" })),

  s("logi", fmt([[
    logger.info("<>", <>)
  ]],
  { i(1, "msg"), i(2, "args") },
  { delimiters = "<>"})),

  s("loge", fmt([[
    logger.error("<>", <>)
  ]],
  { i(1, "msg"), i(2, "args") },
  { delimiters = "<>"})),

  s("logd", fmt([[
    logger.debug("<>", <>)
  ]],
  { i(1, "msg"), i(2, "args") },
  { delimiters = "<>"})),

  s("logw", fmt([[
    logger.warning("<>", <>)
  ]],
  { i(1, "msg"), i(2, "args") },
  { delimiters = "<>" })),

  s("scn", t("self.__class__.__name__")),

  s("dsa", t("Dict[str, Any]")),

  s("pxxx", fmt([[
    print(f"xxx <> {}")
  ]],
  { i(1, "var_name") },
  { delimiters = "<>" })),

  s("ti", fmt([[
    t<> = time.time()
  ]],
  { i(1, "i") },
  { delimiters = "<>" })),

  s("ss", t("%s")),

  s("field", fmt([[
    Field(default=<>)
  ]],
  { i(1, "...") },
  { delimiters = "<>" })),

  s("oN", t("| None")),

  s("ffia", t("from __future__ import annotations")),
}

