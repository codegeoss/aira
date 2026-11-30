abstract class Queries {
  static String fetchAnimeById = r'''
query ($aniId: Int) {
  Media(id: $aniId, type: ANIME) {
    id
    title {
      romaji
      english
      native
    }
    description
    status
    characters(role: MAIN) {
      edges {
        node {
          name {
            full
          }
          image {
            medium
          }
        }
      }
    }
    staff {
      edges {
        node {
          name {
            full
          }
          image {
            medium
          }
        }
      }
    }
  }
}
''';
}
