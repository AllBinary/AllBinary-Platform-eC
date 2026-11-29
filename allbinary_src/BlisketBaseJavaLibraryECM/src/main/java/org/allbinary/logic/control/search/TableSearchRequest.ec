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
import "SearchParams"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "ModDomHelper"
import "SearchData"
import "Node"
import "Document"

public class TableSearchRequest : JObject
{
public:
   JString xslFile;
   JString pageName;
   JString contentType;
   JString keywords;
   SearchParams searchParams;
   TableSearchRequest jinit_TableSearchRequest_4(JString keywords, SearchParams searchParams, JString xslFile, JString contentType)
   {
      jinit_JObject_0();
      {
        this.keywords = keywords;
        this.searchParams = searchParams;
        this.xslFile = xslFile;
        this.pageName = this.pageName;
        this.contentType = contentType;
      }
      return this;
   }
   virtual void setKeywords(JString value)
   {
        this.keywords = value;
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
   virtual JString getKeywords()
   {
        return this.keywords;
   }
   virtual SearchParams getParams()
   {
        return this.searchParams;
   }
   virtual JString getXslFile()
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
        JString path;
        jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
        path = JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp1.XSLPATH))), JR_ofString(this.xslFile));
        return path;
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


void TableSearchRequest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


