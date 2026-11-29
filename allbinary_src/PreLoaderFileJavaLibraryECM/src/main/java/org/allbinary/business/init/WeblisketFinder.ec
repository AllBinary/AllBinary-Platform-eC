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
import "LogUtil"
import "CommonStrings"
import "SubDirectory"
import "AbFile"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "BasicArrayList"
import "StringUtil"

public class WeblisketFinder : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   SubDirectory subDirectory;

   void jfields_WeblisketFinder()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.subDirectory = SubDirectory_getInstance();
   }
   WeblisketFinder jinit_WeblisketFinder_0()
   {
      jinit_JObject_0();
      jfields_WeblisketFinder();
      {
      }
      return this;
   }
   virtual BasicArrayList findAll(JString path)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("findAll"));
            { BasicArrayList jreturnValue = this.subDirectory.search_2_StringAbFile((WeblisketFinder_jclinit(), WeblisketFinder_KEY), AbFile_createAbFile(path)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("findAll"), e);
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PRELOADERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("findAll"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getInstallationPath(AbFile file)
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString filePath;
            int end;
            filePath = file.getPath();
            end = filePath.indexOf_1((WeblisketFinder_jclinit(), WeblisketFinder_KEY));
            if (end < 0) {
                { JString jreturnValue = null; JR_pop(&jtry2); return jreturnValue; }
            }
            { JString jreturnValue = filePath.substring_2(0, end); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PRELOADERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getInstallationPath"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};

WeblisketFinder WeblisketFinder_instance;
JString WeblisketFinder_KEY;

void WeblisketFinder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WeblisketFinder_instance = (WeblisketFinder { }).jinit_WeblisketFinder_0();
   
   WeblisketFinder_KEY = JR_lit("installerdata.dat");
}

WeblisketFinder WeblisketFinder_getInstance()
{
        return (WeblisketFinder_jclinit(), WeblisketFinder_instance);
}

void WeblisketFinder_main_(JString * args)
{
      WeblisketFinder jtemp3;
        StringUtil stringUtil;
        BasicArrayList vector;
        stringUtil = StringUtil_getInstance();
        jtemp3 = WeblisketFinder_getInstance();
        vector = jtemp3.findAll(stringUtil.EMPTY_STRING);
        JR_println(JR_ofInt(vector.size()));
}


