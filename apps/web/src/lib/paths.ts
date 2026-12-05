// Static paths for a page that exists in every interface language: `/x`, `/en/x`, `/ko/x`.
// Pages live at `src/pages/[...lang]/x.astro` and export `getStaticPaths = langPaths`.
export const langPaths = () => [{ params: { lang: undefined } }, { params: { lang: "en" } }, { params: { lang: "ko" } }];
