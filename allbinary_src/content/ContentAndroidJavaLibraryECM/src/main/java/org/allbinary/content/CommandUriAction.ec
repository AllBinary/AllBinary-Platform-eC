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
// package org.allbinary.content
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "StdUtil"
import "ABHashtable"
import "Command"
import "Intent"
import "ResourceUtil"
import "CommonStrings"
import "Uri"

public class CommandUriAction : JObject
{
public:
   LogUtil logUtil;
   ABHashtable hashtable;

   void jfields_CommandUriAction()
   {
      StdUtil jtemp1;
    this.logUtil = LogUtil_getInstance();
    jtemp1 = StdUtil_getInstance();
    this.hashtable = jtemp1.createHashtable();
   }

   CommandUriAction jinit_CommandUriAction_0()
   {
      jinit_JObject_0();
      jfields_CommandUriAction();
      return this;
   }
   virtual void add(Command command, JString url)
   {
        this.hashtable.put_2_ObjectObject(command, url);
   }
   virtual void process(Command command)
   {
      ResourceUtil jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Intent intent;
            intent = this.getIntent(command);
            jtemp3 = ResourceUtil_getInstance();
            
            jtemp3.getContext().startActivity(intent);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Intent getIntent(Command command)
   {
        JString url;
        Uri uri;
        Intent intent;
        url = ((JString)(this.hashtable.get_(command)));
        uri = Uri_parse(url);
        intent = (Intent { }).jinit_Intent_2(Intent_ACTION_VIEW, uri);
        return intent;
   }
};

CommandUriAction CommandUriAction_instance;

void CommandUriAction_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CommandUriAction_instance = (CommandUriAction { }).jinit_CommandUriAction_0();
}

CommandUriAction CommandUriAction_getInstance()
{
        return (CommandUriAction_jclinit(), CommandUriAction_instance);
}


