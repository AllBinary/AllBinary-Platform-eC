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
// package tags.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformTag"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "InputOutputTypeData"

public class GenericViewTag : TransformTag
{
public:
   LogUtil logUtil;
   JString output;
   JString file;

   void jfields_GenericViewTag()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericViewTag jinit_GenericViewTag_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_TransformTag_0();
      jfields_GenericViewTag();
      {
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.JSPTAG)) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual void setOutput(JString value)
   {
      HashMap jtemp2;
      InputOutputTypeData jtemp3;
        this.output = value;
        jtemp3 = InputOutputTypeData_getInstance();
        jtemp2 = this.getPropertiesHashMap();
        jtemp2.put(jtemp3.NAME, this.output);
   }
   virtual void setFile(JString value)
   {
      HashMap jtemp4;
      InputOutputTypeData jtemp5;
        this.file = value;
        jtemp5 = InputOutputTypeData_getInstance();
        jtemp4 = this.getPropertiesHashMap();
        jtemp4.put(jtemp5.FILE_, this.file);
   }
};


void GenericViewTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


