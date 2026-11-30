// My CV: a plain Typst document, compiled to a one-page PDF. The website (endless-quest) also includes it in its
// about page; this same file is kept in PhD-applications.
// Narrower margins keep the PDF to one page; the website has no pages, so it skips them.
#show: body => context if target() == "html" { body } else { set page(margin: 2cm); body }
#set text(size: 10.5pt)
#show title: set align(center)
#show heading: set block(above: 0.85em, below: 0.45em)
#set par(spacing: 0.75em)

#title[Felix Granum – Curriculum Vitae]

#let contact = (
  [Email: #link("mailto:felix.granum@pm.me")[felix.granum\@pm.me], #link("mailto:felix.granum@duke.edu")[felix.granum\@duke.edu]],
  [GitHub: #link("https://github.com/frisbro303")[github.com/frisbro303]],
  [Website: #link("https://frisbro303.github.io/endless-quest/")[frisbro303.github.io/endless-quest]],
  [ORCID: #link("https://orcid.org/0009-0007-3158-0553")[0009-0007-3158-0553]],
)
// Two columns on paper; HTML export ignores grids, so the website gets one line each.
#context if target() == "html" { contact.join(linebreak()) } else {
  grid(columns: (auto, auto), column-gutter: 2.5em, row-gutter: 0.65em, ..contact)
}

= Research Interests

Shape analysis, geometry processing, differential geometry, computational geometry, Gaussian processes, optimal transport, numerical analysis.

= Current Position

*Associate in Research*, Department of Mathematics, Duke University, September 2026 – present \
Supervised by Prof. Ingrid Daubechies.

= Education

*BSc in Mathematics*, University of Southern Denmark, 2023 – 2026 \
Bachelor's thesis: _Fiber Bundle Landmarking of Shape Collections_, supervised by Prof. Shan Shan.

= Research Experience

*Landmarks Are Sections: Gaussian Process Landmarking on Fiber Bundles*, Duke University & University of Southern Denmark, 2024 – present \
Developing a framework I conceived for jointly landmarking shape collections via Gaussian processes defined on fiber bundles, building on my bachelor's thesis. _Manuscript in preparation._

*Statistical Shape Analysis of _Drosophila_ Wings*, Duke University, Northwestern University, Bar-Ilan University & University of Southern Denmark, 2024 – present \
Formulating and implementing the discrete horizontal diffusion maps algorithm and building shape models to analyze whole-wing shape variation in _Drosophila_ (fruit flies) with biologists. _Manuscript in preparation._

*Automated Analysis of Bone Fragment Breakage*, Duke University, University of Minnesota (AMAAZE), University of North Carolina at Greensboro & Bar-Ilan University, 2025 – present \
Developing and implementing methods that segment break faces on 3D meshes of bone fragments and quantify their surface features with spectral and topological summaries, to investigate whether early hominins were the agents of breakage. Used them to identify break faces on elk bones for the group's grant proposal.

= Research Outputs

== Preprints

*Felix Risbro Hjerrild*, Shan Shan, Doug Boyer, Ingrid Daubechies (2024). _signDNE: A python package for ariaDNE and its sign-oriented extension_. #link("https://arxiv.org/abs/2409.05549")[arXiv:2409.05549]. Written under my former name.

== Posters

*Felix Granum* et al. (2026). _Learning the Geometry of Shape Families: A Fiber Bundle Framework_. NITMB workshop #link("https://www.nitmb.org/event/representing-and-learning-morphology-and-shape-dynamics-from-biological-data/")[Representing and Learning Morphology and Shape Dynamics from Biological Data], Chicago, October 2026.

== Software

*HDMaps*, #link("https://github.com/MorphMath/HDMaps")[github.com/MorphMath/HDMaps] \
Co-developed the Python implementation of horizontal diffusion maps.

*signDNE*, #link("https://github.com/frisbro303/SignDNE")[github.com/frisbro303/SignDNE] \
Developed a Python package for ariaDNE and its sign-oriented extension.

= Teaching

*Teaching Assistant, Calculus for Mathematics*, University of Southern Denmark, Fall 2025

*Teaching Assistant, Advanced Linear Algebra*, University of Southern Denmark, Spring 2026

= Other Experience

*QA Tester*, TV 2 Danmark, 2021 – 2022. Manual testing of TV 2’s mobile apps.
