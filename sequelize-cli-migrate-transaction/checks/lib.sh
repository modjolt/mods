# Shared setup: a throwaway Sequelize project on SQLite, run with this checkout's CLI.
set -u
ROOT="$PWD"
CLI="$ROOT/lib/sequelize"
P="$PWD/.apex/cache/mt-$1"
rm -rf "${P:?}"; mkdir -p "$P/config" "$P/migrations"
printf '{"development":{"dialect":"sqlite","storage":"db.sqlite","logging":false}}\n' > "$P/config/config.json"
cli() { (cd "$P" && node "$CLI" "$@") > "$P/out.txt" 2>&1; c=$?; cat "$P/out.txt"; return $c; }
tables() { (cd "$P" && node -e "
const s=require('$ROOT/node_modules/sqlite3');const db=new s.Database('db.sqlite');
db.all(\"select name from sqlite_master where type='table' and name not like 'sqlite_%' order by name\",(e,r)=>{if(e)throw e;console.log(r.map(x=>x.name).join(' '))})"); }
meta() { (cd "$P" && node -e "
const s=require('$ROOT/node_modules/sqlite3');const db=new s.Database('db.sqlite');
db.all('select name from SequelizeMeta order by name',(e,r)=>{console.log(e?'':r.map(x=>x.name).join(' '))})"); }
# A migration that creates two tables and then fails.
failing_up() { cat > "$P/migrations/$1-half-done.js" <<'JS'
module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('Alpha', { id: { type: Sequelize.INTEGER, primaryKey: true } });
    await queryInterface.createTable('Beta', { id: { type: Sequelize.INTEGER, primaryKey: true } });
    throw new Error('fails on purpose after two tables');
  },
  async down() {},
};
JS
}
