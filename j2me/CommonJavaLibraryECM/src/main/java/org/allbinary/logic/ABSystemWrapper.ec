/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class ABSystemWrapper : JObject
{
public:

   ABSystemWrapper jinit_ABSystemWrapper_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void arraycopy(JObject src, int srcPos, JObject dest, int destPos, int length)
   {
        JR_arraycopy(src, srcPos, dest, destPos, length);
   }
   virtual int64 currentTimeMillis()
   {
        return JR_currentTimeMillis();
   }
};

ABSystemWrapper ABSystemWrapper_instance;

void ABSystemWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   ABSystemWrapper_instance = (ABSystemWrapper { }).jinit_ABSystemWrapper_0();
}

ABSystemWrapper ABSystemWrapper_getInstance()
{
        return (ABSystemWrapper_jclinit(), ABSystemWrapper_instance);
}


