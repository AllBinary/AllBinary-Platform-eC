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
// package org.allbinary.logic.control.search
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbContext"
import "SearchParams"
import "StoreFrontInterface"
import "HashMap"
import "PageContext"
import "ModDomHelper"
import "SearchData"
import "Node"
import "Document"

public class SearchRequest : AbContext
{
public:
   JString xslFile;
   JString pageName;
   JString contentType;
   SearchParams searchParams;
   JObject storeFront;
   SearchRequest jinit_SearchRequest_6(JObject storeFront, SearchParams searchParams, JString xslFile, JString contentType, HashMap propertiesHashMap, PageContext pageContext)
   {
      {
        jinit_AbContext_2(propertiesHashMap, pageContext);
        this.storeFront = storeFront;
        this.searchParams = searchParams;
        this.xslFile = xslFile;
        this.pageName = this.pageName;
        this.contentType = contentType;
      }
      return this;
   }
   virtual void setStoreFront(JObject storeFront)
   {
        this.storeFront = storeFront;
   }
   virtual void setParams(SearchParams searchParams)
   {
        this.searchParams = searchParams;
   }
   virtual void setXslFile(JString value)
   {
        this.xslFile = value;
   }
   virtual void setFileBaseName(JString value)
   {
        this.pageName = value;
   }
   virtual void setContentType(JString value)
   {
        this.contentType = value;
   }
   virtual JObject getStoreFront()
   {
        return this.storeFront;
   }
   virtual SearchParams getParams()
   {
        return this.searchParams;
   }
   virtual JString getXslFile()
   {
        return this.xslFile;
   }
   virtual JString getFileBaseName()
   {
        return this.pageName;
   }
   virtual JString getContentType()
   {
        return this.contentType;
   }
   virtual Node getFileBaseNameNode(Document document)
   {
        return ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (SearchData_jclinit(), SearchData_FILENAME), this.getFileBaseName());
   }
};


void SearchRequest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


