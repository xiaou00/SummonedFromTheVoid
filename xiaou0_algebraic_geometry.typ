#import "template.typ": *

#show: doc => conf(
  title: [
    「仿佛来自虚空」
  ],
  subtitle: [代数几何入门],
  date: "2026",
  cover-image: "cover.png",
  doc,
)

#include "chapters/chapter_00.typ"

#part[「形」而上学]

#include "chapters/chapter_01.typ"

#include "chapters/chapter_02.typ"
