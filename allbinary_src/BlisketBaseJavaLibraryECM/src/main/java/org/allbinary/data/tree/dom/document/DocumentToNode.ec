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
// package org.allbinary.data.tree.dom.document
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Replace"
import "StringUtil"

public class DocumentToNode : JObject
{
public:
   DocumentToNode jinit_DocumentToNode_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString DocumentToNode_XMLROOT;
JString DocumentToNode_XMLROOTSTART;
JString DocumentToNode_XMLROOTEND;
JString DocumentToNode_XMLJSPROOTSTART;
JString DocumentToNode_XMLEND;
JString DocumentToNode_XMLJSPROOTENDSTART;

void DocumentToNode_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DocumentToNode_XMLROOT = JR_lit("<?xml version=\"1.0\" encoding=\"UTF-8\"?>");
   
   DocumentToNode_XMLROOTSTART = JR_lit("<?xml");
   
   DocumentToNode_XMLROOTEND = JR_lit("?>");
   
   DocumentToNode_XMLJSPROOTSTART = JR_lit("<jsp:root");
   
   DocumentToNode_XMLEND = JR_lit(">");
   
   DocumentToNode_XMLJSPROOTENDSTART = JR_lit("</jsp:root");
}

JString DocumentToNode_convertDocumentToNodeString(JString documentString)
{
      StringUtil jtemp1;
        Replace replaceXmlRoot;
        documentString = DocumentToNode_remove(documentString, (DocumentToNode_jclinit(), DocumentToNode_XMLJSPROOTSTART), (DocumentToNode_jclinit(), DocumentToNode_XMLEND));
        documentString = DocumentToNode_remove(documentString, (DocumentToNode_jclinit(), DocumentToNode_XMLJSPROOTENDSTART), (DocumentToNode_jclinit(), DocumentToNode_XMLEND));
        jtemp1 = StringUtil_getInstance();
        replaceXmlRoot = (Replace { }).jinit_Replace_2_StringString((DocumentToNode_jclinit(), DocumentToNode_XMLROOT), jtemp1.EMPTY_STRING);
        return replaceXmlRoot.all(documentString);
}

JString DocumentToNode_removeXmlDefinitionFromDocumentString(JString documentString)
{
        return DocumentToNode_remove(documentString, (DocumentToNode_jclinit(), DocumentToNode_XMLROOTSTART), (DocumentToNode_jclinit(), DocumentToNode_XMLROOTEND));
}

JString DocumentToNode_remove(JString documentString, JString start, JString end)
{
        int startIndex;
        startIndex = 0;
        while (((startIndex = documentString.indexOf_1(start))) != -1) {
            if (startIndex >= 0) {
                int endIndex;
                endIndex = documentString.indexOf_2(end, startIndex);
                if (endIndex >= 0) {
                    JString startString;
                    JString resultString;
                    startString = documentString.substring_2(0, startIndex);
                    resultString = documentString.substring_1(endIndex + 1);
                    return JR_concat(JR_ofString(startString), JR_ofString(resultString));
                }
            }
        }
        return documentString;
}


