# ベースイメージにNode.jsを指定
FROM node:18-alpine

# 作業ディレクトリを設定
WORKDIR /app

# package.jsonとpackage-lock.jsonをコピー
COPY package*.json ./

# 依存関係をインストール
RUN npm install

# ソースコードをコピー
COPY . .

# Next.jsの開発サーバーを起動
CMD ["npm", "run", "dev"]

# コンテナが待ち受けるポート
EXPOSE 3000
