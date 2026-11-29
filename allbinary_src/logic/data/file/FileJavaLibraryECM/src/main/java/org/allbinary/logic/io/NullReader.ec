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
import "Reader"
import "IOException"

public class NullReader : Reader
{
public:

   NullReader jinit_NullReader_0()
   {
      jinit_Reader_0();
      return this;
   }
   virtual int read_0()
   {
        return -1;
   }
   virtual int read_3(uint16 * cbuf, int off, int len)
   {
        return -1;
   }
   virtual bool ready()
   {
        return false;
   }
   virtual int64 skip(int64 n)
   {
        return 0LL;
   }
   virtual void close()
   {
   }
};

NullReader NullReader_NULL_READER;

void NullReader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullReader_NULL_READER = (NullReader { }).jinit_NullReader_0();
}


