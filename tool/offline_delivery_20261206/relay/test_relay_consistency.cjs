const assert=require('assert/strict');
const {waitForNoTemporaryArtifact}=require('./relay_windows.cjs');
const prefix='otzaria-drive-window-';
const deleted={id:123,name:prefix+'008'};
function fake(states) {
  let index=0;
  return {async listArtifacts(){return {artifacts:states[Math.min(index++,states.length-1)]};}};
}
(async()=>{
  await waitForNoTemporaryArtifact(fake([[]]),prefix);
  await waitForNoTemporaryArtifact(fake([[deleted],[deleted],[]]),prefix,deleted,{pollMs:1,timeoutMs:100});
  await assert.rejects(()=>waitForNoTemporaryArtifact(fake([[deleted]]),prefix,null),/Foreign/);
  await assert.rejects(()=>waitForNoTemporaryArtifact(fake([[{id:999,name:deleted.name}]]),prefix,deleted),/Foreign/);
  await assert.rejects(()=>waitForNoTemporaryArtifact(fake([[{id:123,name:prefix+'wrong'}]]),prefix,deleted),/Foreign/);
  await assert.rejects(()=>waitForNoTemporaryArtifact(fake([[deleted]]),prefix,deleted,{pollMs:1,timeoutMs:15}),/Timed out/);
  await waitForNoTemporaryArtifact(fake([[deleted],[]]),prefix,deleted,{pollMs:1,timeoutMs:100});
  console.log('PASS: empty list, transient tombstone, foreign ID/name, unapproved tombstone, bounded timeout, reappearing same tombstone');
})().catch(error=>{console.error(error);process.exitCode=1;});
