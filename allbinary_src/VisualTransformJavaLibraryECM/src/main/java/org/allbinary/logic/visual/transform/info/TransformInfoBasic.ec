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
// package org.allbinary.logic.visual.transform.info
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbContext"
import "TransformInfoHttpInterface"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "TransformInfoObjectConfigInterface"
import "AbPath"
import "Document"
import "BasicArrayList"
import "WeblisketSessionInterface"

//Hack class should not exist
public class TransformInfoBasic : AbContext
{
public:
   JObject storeFrontInterface;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformInfoHttpInterface") || !strcmp(jname, "TransformInfoInterface") || !strcmp(jname, "TableMappingInterface") || AbContext::jimplements(jname);
   }
   TransformInfoBasic jinit_TransformInfoBasic_3(JObject storeFrontInterface, HashMap propertiesHashMap, PageContext pageContext)
   {
      {
        jinit_AbContext_2(propertiesHashMap, pageContext);
        this.storeFrontInterface = storeFrontInterface;
      }
      return this;
   }
   virtual JString getStoreName()
   {
        return ((JString)((void * (*)(void *))JR_method(this.storeFrontInterface, "getName"))(this.storeFrontInterface));
   }
   virtual JString log()
   {
        return this.commonStrings.NOT_IMPLEMENTED;
   }
   virtual void override(HashMap hashMap)
   {
   }
   virtual JString getName()
   {
        return null;
   }
   virtual JString getObjectFile()
   {
        return null;
   }
   virtual JObject getObject()
   {
        return null;
   }
   virtual JObject getObjectConfigInterface()
   {
        return null;
   }
   virtual void setObjectConfigInterface(JObject transformInfoObjectConfigInterface)
   {
   }
   virtual AbPath getTemplateFilePath()
   {
        return null;
   }
   virtual JString getTemplateFile()
   {
        return null;
   }
   virtual JString getTemplate()
   {
        return null;
   }
   virtual AbPath getDataFilePath()
   {
        return null;
   }
   virtual JString getDataFile()
   {
        return null;
   }
   virtual Document getDataDocument()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual void setName(JString value)
   {
   }
   virtual void setStoreName(JString value)
   {
   }
   virtual void setObjectFile(JString value)
   {
   }
   virtual void setObject(JObject anyType)
   {
   }
   virtual void setObjectConfigFile(JString value)
   {
   }
   virtual void setTemplateFile(JString value)
   {
   }
   virtual void setTemplate(JString value)
   {
   }
   virtual void setDataFile(JString value)
   {
   }
   virtual void setData(JString value)
   {
   }
   virtual void setChild()
   {
   }
   virtual bool isChild()
   {
        return true;
   }
   virtual JString getImportUriPath()
   {
        return null;
   }
   virtual void setImportUriPath(JString importUriPath)
   {
   }
   virtual JObject getKey()
   {
        return null;
   }
   virtual BasicArrayList toVector()
   {
        return null;
   }
   virtual HashMap toHashMap()
   {
        return null;
   }
   virtual JObject getWeblisketSession()
   {
        return AbContext::getWeblisketSession();
   }
   virtual PageContext getPageContext()
   {
        return AbContext::getPageContext();
   }
   virtual HashMap getPropertiesHashMap()
   {
        return AbContext::getPropertiesHashMap();
   }
};


void TransformInfoBasic_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


