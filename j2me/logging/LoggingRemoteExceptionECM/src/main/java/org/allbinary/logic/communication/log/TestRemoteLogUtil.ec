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
// package org.allbinary.logic.communication.log
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Globals"
import "LogUtil"
import "CommonStrings"

public class TestRemoteLogUtil : JObject
{
public:
   TestRemoteLogUtil jinit_TestRemoteLogUtil_0()
   {
      Globals jtemp1;
      jinit_JObject_0();
      {
        LogUtil logUtil;
        CommonStrings commonStrings;
        
        jtemp1 = Globals_getInstance();
        jtemp1.init(JR_getClass(this).getClassLoader(), (TestRemoteLogUtil_jclinit(), TestRemoteLogUtil_PATH));
        logUtil = LogUtil_getInstance();
        commonStrings = CommonStrings_getInstance();
        logUtil.put(commonStrings.EXCEPTION, JR_lit("Test"), JR_lit("TestClass"), (Exception { }).jinit_Exception_1(JR_lit("Pretend Exception")));
      }
      return this;
   }
};

JString TestRemoteLogUtil_PATH;

void TestRemoteLogUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TestRemoteLogUtil_PATH = JR_lit("G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\");
}

void TestRemoteLogUtil_main_(JString * args)
{
        (TestRemoteLogUtil { }).jinit_TestRemoteLogUtil_0();
}


