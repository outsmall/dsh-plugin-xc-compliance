import test from 'node:test'
import assert from 'node:assert/strict'
import { inputConfig, makeApply, ENDPOINT, COMBINED_ENDPOINT, EXPECTED_TOOLS, COMBINED_TOOLS } from '../lib/contract.js'

test('only approved endpoints and explicit activation', () => {
  assert.equal(inputConfig({enabled:true, endpoint:ENDPOINT}).url, ENDPOINT)
  assert.equal(inputConfig({enabled:true, endpoint:COMBINED_ENDPOINT}).url, COMBINED_ENDPOINT)
  assert.throws(()=>inputConfig({enabled:false,endpoint:ENDPOINT}))
  assert.throws(()=>inputConfig({enabled:true,endpoint:'https://example.org/mcp'}))
  assert.throws(()=>inputConfig({enabled:true,endpoint:ENDPOINT,extra:true}))
})
for (const [endpoint,expected] of [[ENDPOINT,EXPECTED_TOOLS],[COMBINED_ENDPOINT,COMBINED_TOOLS]]) {
  test('exact catalog required for '+endpoint, async () => {
    let applied=0
    const ctx={effect(){}}
    const client={Config:x=>x,probeServer:async()=>({ok:true,closeConfirmed:true,toolNames:expected}),apply:async()=>{applied++}}
    await makeApply(client)(ctx,{enabled:true,endpoint})
    assert.equal(applied,1)
    client.probeServer=async()=>({ok:true,closeConfirmed:true,toolNames:[...expected,'unexpected']})
    await assert.rejects(()=>makeApply(client)(ctx,{enabled:true,endpoint}))
    assert.equal(applied,1)
  })
}
