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
// package org.allbinary.business.init
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Directory"
import "AbPath"

public class InitInfo2 : JObject
{
public:
   Directory directory;

   void jfields_InitInfo2()
   {
    this.directory = Directory_getInstance();
   }

   InitInfo2 jinit_InitInfo2_0()
   {
      jinit_JObject_0();
      jfields_InitInfo2();
      return this;
   }
   virtual bool isTestHtmlPathValid(AbPath value)
   {
        return this.directory.create_1_AbPath(value);
   }
   virtual bool isMainPathValid(AbPath value)
   {
        return this.directory.create_1_AbPath(value);
   }
};

InitInfo2 InitInfo2_instance;

void InitInfo2_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InitInfo2_instance = (InitInfo2 { }).jinit_InitInfo2_0();
}

InitInfo2 InitInfo2_getInstance()
{
        return (InitInfo2_jclinit(), InitInfo2_instance);
}


