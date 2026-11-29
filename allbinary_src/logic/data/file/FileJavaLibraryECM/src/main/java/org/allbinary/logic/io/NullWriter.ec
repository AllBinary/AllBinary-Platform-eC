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
import "Writer"
import "IOException"

public class NullWriter : Writer
{
public:

   NullWriter jinit_NullWriter_0()
   {
      jinit_Writer_0();
      return this;
   }
   virtual void write_1_int(int c)
   {
   }
   virtual void write_3_charAintint(uint16 * cbuf, int off, int len)
   {
   }
   virtual void write_1_String(JString str)
   {
   }
   virtual void write_3_Stringintint(JString str, int off, int len)
   {
   }
   virtual void flush()
   {
   }
   virtual void close()
   {
   }
};

NullWriter NullWriter_NULL_WRITER;

void NullWriter_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullWriter_NULL_WRITER = (NullWriter { }).jinit_NullWriter_0();
}


