// ===========================================================
// HEADER FILES
// ===========================================================
#include <iostream> // g++ compiles (standard C++)
#include "book.h"   // nvcc compiles (CUDA helper macros)
using namespace std;// g++ compiles (standard C++)
// ===========================================================
// CONSTANTS (grid size) - Preprocessor (runs before both compilers)
// ===========================================================
#define Lx 10 
#define Ly 1   
#define Q 1    
// ===========================================================
// CUDA KERNEL - runs on GPU callable from CPU running
// ===========================================================
//------------- nvcc compiles to run on GPU ------------------------
__global__ void helloFromGPU(void){
  //-------------nvcc compiles and GPU runs ------------------------
  printf("Hello World from GPU thread %d!\n",threadIdx.x);// threadIdx.x is a CUDA built-in variable (available on GPU) 
}
// ===========================================================
// MAIN FUNCTION - runs entirely on the CPU. Only the kernel runs on the GPU
//============================================================
int main(){
  // ---------- g++ compiles (Standard C++ output) and CPU runs -------
  cout<<"Hello World from CPU!"<<endl;

  // ------------- nvcc compiles (CUDA types) - and CPU runs --------
  // dim3 is a CUDA type - it's a CPU variable that defines grid/block dimensions
  dim3 block(Lx,1,1);// 10 threads in one block in x (CPU variable)
  dim3 grid(1,1,1);  // 1 block in the grid in x (CPU variable) 
  // -------- runs on CPU but tells GPU to start executing ----------
  helloFromGPU<<<grid,block>>>();

  // ------ nvcc compiles (CUDA runtime) - CPU runs, waits for GPU --------
  // cudaDeviceSynchronize() is a CUDA runtime function
  // HANDLE_ERROR is a macro that checks for CUDA errors, runs on the CPU and locks until GPU work is done 
  HANDLE_ERROR(cudaDeviceSynchronize()); 
  
  return 0;
}
