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
// package org.allbinary.globals
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "UrlGlobalsInterface"
import "InitInfo"
import "StringValidationUtil"

public class WebAppUrlGlobals : UrlGlobalsInterface
{
public:
   JString path;
   bool isWebappPathSet;

   void jfields_WebAppUrlGlobals()
   {
    this.isWebappPathSet = false;
   }

   WebAppUrlGlobals jinit_WebAppUrlGlobals_0()
   {
      jinit_UrlGlobalsInterface_0();
      jfields_WebAppUrlGlobals();
      return this;
   }
   virtual bool isTestingMode()
   {
      InitInfo jtemp1;
        jtemp1 = InitInfo_getInstance();
        return jtemp1.isTesting();
   }
   virtual JString getWebappPath()
   {
        return this.path;
   }
   virtual void setWebappPath(JString path)
   {
        path = path;
        this.isWebappPathSet = true;
   }
   virtual JString getTestHtmlPath()
   {
      InitInfo jtemp2;
        jtemp2 = InitInfo_getInstance();
        return jtemp2.getTestHtmlPath();
   }
   virtual JString getMainPath()
   {
      InitInfo jtemp3;
      StringValidationUtil jtemp4;
        JString mainPath;
        jtemp3 = InitInfo_getInstance();
        mainPath = jtemp3.getMainPath();
        jtemp4 = StringValidationUtil_getInstance();
        if (!jtemp4.isEmpty(mainPath)) {
            return mainPath;
        } else if (this.isWebappPathSet) {
            return this.getWebappPath();
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Webapp Path is not set")));
        }
   }
};


void WebAppUrlGlobals_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


