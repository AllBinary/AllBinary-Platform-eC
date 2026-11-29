/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
import "BufferedReader"
import "FileReader"
import "AbFileNativeUtil"
import "AbFile"

public class BufferedLineReader : JObject
{
public:
   BufferedReader tmpIn;
   BufferedLineReader jinit_BufferedLineReader_1(AbFile file)
   {
      jinit_JObject_0();
      {
        this.tmpIn = (BufferedReader { }).jinit_BufferedReader_1((FileReader { }).jinit_FileReader_1(AbFileNativeUtil_get_(file)));
      }
      return this;
   }
   virtual void readUpToLines(int64 readAheadIndex)
   {
   }
   virtual JString readLine()
   {
        return this.tmpIn.readLine();
   }
   virtual bool ready()
   {
        return this.tmpIn.ready();
   }
   virtual int64 getSize()
   {
        return 0LL;
   }
   virtual int getCurrent()
   {
        return 0;
   }
};


void BufferedLineReader_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


