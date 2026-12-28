export default {
  fetch: ({ url }) => {
    const { pathname, search } = new URL(url)
    return Response.redirect(`https://usetelinha.com.br${pathname}${search}`, 301)
  },
}
