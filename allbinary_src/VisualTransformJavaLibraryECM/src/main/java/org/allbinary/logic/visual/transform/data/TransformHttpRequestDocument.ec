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
// package org.allbinary.logic.visual.transform.data
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TransformDocumentInterface"
import "LogUtil"
import "CommonStrings"
import "Node"
import "Document"
import "AcceptableResponseGenerator"
import "HttpServletRequest"
import "DomDocumentHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "PageContext"
import "WeblisketSession"
import "SearchRequest"
import "StringMaker"
import "XmlDocumentHelper"

public class TransformHttpRequestDocument : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   Node baseNode;
   Document document;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformDocumentInterface") || JObject::jimplements(jname);
   }

   void jfields_TransformHttpRequestDocument()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   TransformHttpRequestDocument jinit_TransformHttpRequestDocument_2(PageContext pageContext, WeblisketSession weblisketSession)
   {
      AcceptableResponseGenerator jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_TransformHttpRequestDocument();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString contentType;
            Node contentTypeNode;
            Node languageTypeNode;
            Node localTypeNode;
            jtemp1 = AcceptableResponseGenerator_getInstance();
            contentType = jtemp1.get_(((HttpServletRequest)(pageContext.getRequest())));
            this.document = DomDocumentHelper_create_0();
            contentTypeNode = this.document.createElement(contentType);
            languageTypeNode = this.document.createElement((TransformHttpRequestDocument_jclinit(), TransformHttpRequestDocument_language));
            localTypeNode = this.document.createElement((TransformHttpRequestDocument_jclinit(), TransformHttpRequestDocument_local));
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild(localTypeNode);
            contentTypeNode.appendChild(languageTypeNode);
            this.document.appendChild(contentTypeNode);
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGSERROR)) {
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   TransformHttpRequestDocument jinit_TransformHttpRequestDocument_1(SearchRequest searchRequest)
   {
      LogConfigTypeFactory jtemp4;
      jinit_JObject_0();
      jfields_TransformHttpRequestDocument();
      {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString contentType;
            Node contentTypeNode;
            Node languageTypeNode;
            Node localTypeNode;
            contentType = searchRequest.getContentType();
            this.document = DomDocumentHelper_create_0();
            contentTypeNode = this.document.createElement(contentType);
            languageTypeNode = this.document.createElement((TransformHttpRequestDocument_jclinit(), TransformHttpRequestDocument_language));
            localTypeNode = this.document.createElement((TransformHttpRequestDocument_jclinit(), TransformHttpRequestDocument_local));
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild(localTypeNode);
            contentTypeNode.appendChild(languageTypeNode);
            this.document.appendChild(contentTypeNode);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
   virtual Node getBaseNode()
   {
        return this.baseNode;
   }
   virtual Document getDoc()
   {
        return this.document;
   }
   virtual JString log()
   {
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        if (this.baseNode != null) {
            stringBuffer.append(JR_lit("BaseNode: "));
            stringBuffer.append(this.baseNode.getNodeName());
        } else {
            stringBuffer.append(JR_lit("Log-Error: BaseNode is Null"));
        }
        stringBuffer.append(JR_lit("\nDocument: "));
        stringBuffer.append(XmlDocumentHelper_toString1(this.document));
        return stringBuffer.toString();
   }
};

JString TransformHttpRequestDocument_language;
JString TransformHttpRequestDocument_local;

void TransformHttpRequestDocument_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TransformHttpRequestDocument_language = JR_lit("en");
   
   TransformHttpRequestDocument_local = JR_lit("US");
}


