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
// package org.allbinary.graphics.j2me
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "MyFrame"

public class StatusFactory : JObject
{
public:
   LogUtil logUtil;
   JString SETSTATUS;
   JString STATUS_LABEL;

   void jfields_StatusFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.SETSTATUS = JR_lit("setStatus");
    this.STATUS_LABEL = JR_lit("Status: ");
   }

   StatusFactory jinit_StatusFactory_0()
   {
      jinit_JObject_0();
      jfields_StatusFactory();
      return this;
   }
   virtual void setStatusNoLog(JString status)
   {
        (MyFrame_jclinit(), MyFrame_statusJLabel).setText(status);
   }
   virtual void setStatus(JString status)
   {
        this.setStatusNoLog(status);
        this.logUtil.putF(JR_concat(JR_ofString(this.STATUS_LABEL), JR_ofString(status)), this, this.SETSTATUS);
   }
};

StatusFactory StatusFactory_instance;

void StatusFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StatusFactory_instance = (StatusFactory { }).jinit_StatusFactory_0();
}

StatusFactory StatusFactory_getInstance()
{
        return (StatusFactory_jclinit(), StatusFactory_instance);
}


