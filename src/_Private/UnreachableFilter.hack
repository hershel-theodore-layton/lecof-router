/** lecof-router is MIT licensed, see /LICENSE. */
namespace HTL\Lecof\_Private;

use namespace HTL\LecofInterfaces;
use function HTL\Pragma\pragma;
use function vsprintf;

final class UnreachableFilter implements LecofInterfaces\Filter<nothing> {
  public function __construct(
    private string $format,
    private vec<mixed> $args,
  )[] {}

  public function filter(
    LecofInterfaces\RequestInfo $_request_info,
    int $_index,
  )[self::CTX]: nothing {
    // The format and argument list are only available at runtime.
    pragma('PhaLinters', 'fixme:disallowed_function_type_or_constant');
    $message = vsprintf($this->format, $this->args) as string;
    throw new InvariantException($message);
  }
}
