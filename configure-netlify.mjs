import fs from 'node:fs';
import readline from 'node:readline/promises';
import { stdin as input, stdout as output } from 'node:process';
const rl=readline.createInterface({input,output});
try {
 console.log('\nBizBoost SA production API connection');
 const raw=(await rl.question('Enter the Render API origin (for example https://bizboost-sa-api.onrender.com): ')).trim();
 let url;try{url=new URL(raw);}catch{throw new Error('That is not a valid URL.');}
 if(url.protocol!=='https:')throw new Error('The production API must use HTTPS.');
 if(url.pathname!=='/'||url.search||url.hash)throw new Error('Enter only the API origin, without a path, query or fragment.');
 const origin=url.origin;
 const target=`[build]\n  command = "npm run build"\n  publish = "dist"\n\n[[redirects]]\n  from = "/api/*"\n  to = "${origin}/api/:splat"\n  status = 200\n  force = true\n\n[[redirects]]\n  from = "/*"\n  to = "/index.html"\n  status = 200\n`;
 if(fs.existsSync('netlify.toml'))fs.copyFileSync('netlify.toml','netlify.toml.before-api-change.bak');
 fs.writeFileSync('netlify.toml',target,'utf8');
 console.log(`Saved API proxy: ${origin}`);
 console.log('Netlify forwards /api/* to Render. Keep APP_ORIGIN on Render set to https://bizboost-sa.online.');
} finally {rl.close();}
