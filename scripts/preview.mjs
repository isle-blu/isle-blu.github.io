// 빌드한 public/을 GitHub Pages처럼 확장자 없는 주소로 보여 준다.
// Quartz의 --serve는 node_modules까지 감시하다 EMFILE로 죽어서 쓰지 않는다.
import http from "node:http"
import { createRequire } from "node:module"

const [quartzDir, publicDir, port = "8080"] = process.argv.slice(2)
const handler = createRequire(`${quartzDir}/package.json`)("serve-handler")

http
  .createServer((req, res) => handler(req, res, { public: publicDir, directoryListing: false }))
  .listen(Number(port), "127.0.0.1", () => console.log(`미리보기: http://localhost:${port}`))
