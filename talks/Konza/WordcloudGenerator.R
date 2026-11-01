pacman::p_load(tidyverse, ggwordcloud)

words <- read_csv('C:/Users/devan/GitHubLocal/LaTeX/talks/Konza/WordCloudData.csv')

wc <- ggplot(words, aes(label = word, size = count, color = count)) +
  geom_text_wordcloud_area() +
  scale_size_area(max_size = 24) +
  scale_color_viridis_c() +
  theme_minimal()

  ggsave('C:/Users/devan/GitHubLocal/LaTeX/figures/wordcloud.png')
  dev.off() 
  