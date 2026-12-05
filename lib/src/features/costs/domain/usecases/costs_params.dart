/// Shared parameters for the Costs use cases. Dates are restaurant-local
/// calendar dates; `end` is exclusive.
typedef RangeParams = ({DateTime start, DateTime end});

typedef PeriodParams = ({DateTime start, DateTime end, DateTime previousStart});

typedef PageParams = ({DateTime start, DateTime end, int limit, int offset});
