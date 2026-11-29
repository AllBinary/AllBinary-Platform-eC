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
// package org.allbinary.business.category.properties
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CategoryPropertiesFactoryInterface"
import "LogUtil"
import "CategoryPropertiesInterface"
import "CategoryProperties"
import "Node"
import "HashMap"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class CategoryPropertiesFactory : JObject
{
public:
   LogUtil logUtil;
   JObject categoryPropertiesInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "CategoryPropertiesFactoryInterface") || JObject::jimplements(jname);
   }

   void jfields_CategoryPropertiesFactory()
   {
    this.logUtil = LogUtil_getInstance();
   }
   CategoryPropertiesFactory jinit_CategoryPropertiesFactory_1_String(JString name)
   {
      jinit_JObject_0();
      jfields_CategoryPropertiesFactory();
      {
        this.categoryPropertiesInterface = ((JObject)((CategoryProperties { }).jinit_CategoryProperties_1_String(name)));
      }
      return this;
   }
   CategoryPropertiesFactory jinit_CategoryPropertiesFactory_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_CategoryPropertiesFactory();
      {
        this.categoryPropertiesInterface = ((JObject)((CategoryProperties { }).jinit_CategoryProperties_1_Node(node)));
      }
      return this;
   }
   CategoryPropertiesFactory jinit_CategoryPropertiesFactory_1_HashMap(HashMap categoryPropertiesHashMap)
   {
      jinit_JObject_0();
      jfields_CategoryPropertiesFactory();
      {
        this.categoryPropertiesInterface = ((JObject)((CategoryProperties { }).jinit_CategoryProperties_1_HashMap(categoryPropertiesHashMap)));
      }
      return this;
   }
   virtual JObject getInstance()
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { JObject jreturnValue = ((JObject)(this.categoryPropertiesInterface)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.ENTITYFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void CategoryPropertiesFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


