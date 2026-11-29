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
// package views.generic.address
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "CommonStrings"
import "StreetAddressData"
import "Node"
import "URLGLOBALS"
import "FREEBLISKET_PATH_GLOBALS"
import "LineReader"
import "ModDomHelper"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Document"

public class StatesView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_StatesView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   StatesView jinit_StatesView_0()
   {
      jinit_JObject_0();
      jfields_StatesView();
      {
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      FREEBLISKET_PATH_GLOBALS jtemp1;
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            JString statesFile;
            LineReader lineReader;
            node = document.createElement((StreetAddressData_jclinit(), StreetAddressData_STATES));
            jtemp1 = FREEBLISKET_PATH_GLOBALS_getInstance();
            statesFile = JR_concat(JR_ofString(JR_concat(JR_ofString(URLGLOBALS_getMainPath()), JR_ofString(jtemp1.LINEDATAPATH))), JR_ofString(JR_lit("states.txt")));
            lineReader = (LineReader { }).jinit_LineReader_1(statesFile);
            while (lineReader.hasNext()) {
                JString option;
                option = lineReader.next();
                node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (StreetAddressData_jclinit(), StreetAddressData_STATE), option));
            }
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLLOGGING)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void StatesView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


