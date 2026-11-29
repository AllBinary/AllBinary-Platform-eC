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
import "DataOutputStream"
import "OutputStream"

public class AbDataOutputStream : DataOutputStream
{
public:
   AbDataOutputStream jinit_AbDataOutputStream_1(OutputStream out)
   {
      {
        jinit_DataOutputStream_1_OutputStream(out);
      }
      return this;
   }
};


void AbDataOutputStream_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


