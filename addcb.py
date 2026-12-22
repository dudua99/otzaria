import sys,re
p=sys.argv[1]; s=open(p).read()
out=s
for fn in ["search_exact_stream_with_counts","search_advanced_stream_with_counts","search_fuzzy_stream_with_counts"]:
    i=s.index("    pub fn %s("%fn)
    # find start of preceding attributes line? just take from 'pub fn'
    j=s.index("        Self::surface_stream_error(&sink, request.finish(result))\n    }\n", i)
    j=j+len("        Self::surface_stream_error(&sink, request.finish(result))\n    }\n")
    body=s[i:j]
    body=body.replace("pub fn %s("%fn,"#[flutter_rust_bridge::frb(ignore)]\n    #[allow(clippy::too_many_arguments)]\n    pub fn %s_cb("%fn,1)
    body=body.replace("sink: StreamSink<SearchStreamUpdate>,","sink: &mut dyn FnMut(SearchStreamUpdate) -> bool,")
    body=body.replace("sink.add(update).is_ok()","sink(update)")
    body=body.replace("Self::surface_stream_error(&sink, request.finish(result))","request.finish(result)")
    assert "sink.add" not in body, fn
    out=out.replace(s[i:j], s[i:j]+"\n    "+body,1)
open(p,"w").write(out)
