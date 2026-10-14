#define main runtime_main
#include "../../../software/tests/runtime_checks.c"
#undef main
static LONG WINAPI crash(EXCEPTION_POINTERS *e) {
 fprintf(stderr,"EXCEPTION code=%lx address=%p base=%p access=%llx rsp=%llx\n",e->ExceptionRecord->ExceptionCode,e->ExceptionRecord->ExceptionAddress,GetModuleHandleA(NULL),(unsigned long long)e->ExceptionRecord->ExceptionInformation[1],(unsigned long long)e->ContextRecord->Rsp);
 fflush(stderr);return EXCEPTION_EXECUTE_HANDLER;
}
int main(int argc,char **argv) {SetUnhandledExceptionFilter(crash);return runtime_main(argc,argv);}
