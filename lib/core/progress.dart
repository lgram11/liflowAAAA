/// Share of completed items, from 0 to 1. An empty list counts as 0.
double completion(Iterable<bool> done) =>
    done.isEmpty ? 0 : done.where((d) => d).length / done.length;
