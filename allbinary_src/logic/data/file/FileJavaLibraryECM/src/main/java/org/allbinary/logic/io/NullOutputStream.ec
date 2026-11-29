/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
 * 
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 * 
 * Created By: Travis Berthelot 
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "OutputStream"
import "IOException"

public class NullOutputStream : OutputStream
{
public:

   NullOutputStream jinit_NullOutputStream_0()
   {
      jinit_OutputStream_0();
      return this;
   }
   virtual void write_1_int(int b)
   {
   }
   virtual void write_3(char * b, int off, int len)
   {
   }
   virtual void close()
   {
   }
};

NullOutputStream NullOutputStream_NULL_OUTPUT_STREAM;

void NullOutputStream_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullOutputStream_NULL_OUTPUT_STREAM = (NullOutputStream { }).jinit_NullOutputStream_0();
}


