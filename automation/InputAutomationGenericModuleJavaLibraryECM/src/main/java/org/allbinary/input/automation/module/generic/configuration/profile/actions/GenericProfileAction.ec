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
// package org.allbinary.input.automation.module.generic.configuration.profile.actions
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DomNodeInterface"
import "LogUtil"
import "GenericProfileActionScript"
import "GenericProfileActionJPanel"
import "DomSearchHelper"
import "GenericProfileActionData"
import "Node"
import "DomNodeHelper"
import "StdUtil"
import "HashMap"
import "ModDomHelper"
import "Document"

public class GenericProfileAction : JObject
{
public:
   LogUtil logUtil;
   JString name;
   GenericProfileActionScript genericProfileActionScript;
   GenericProfileActionJPanel genericProfileActionJPanel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_GenericProfileAction()
   {
    this.logUtil = LogUtil_getInstance();
   }
   GenericProfileAction jinit_GenericProfileAction_2(GenericProfileActionJPanel genericProfileActionJPanel, Node node)
   {
      jinit_JObject_0();
      jfields_GenericProfileAction();
      {
        Node actionNameNode;
        actionNameNode = DomSearchHelper_getNode((GenericProfileActionData_jclinit(), GenericProfileActionData_NAME), node.getChildNodes());
        if (actionNameNode != null) {
            this.name = DomNodeHelper_getTextNodeValue_1(actionNameNode);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Profile Action Name Node Null")));
        }
        this.setGenericProfileActionScript((GenericProfileActionScript { }).jinit_GenericProfileActionScript_2(this.genericProfileActionJPanel, node));
      }
      return this;
   }
   GenericProfileAction jinit_GenericProfileAction_1(JString name)
   {
      jinit_JObject_0();
      jfields_GenericProfileAction();
      {
        this.name = name;
        this.setGenericProfileActionScript((GenericProfileActionScript { }).jinit_GenericProfileActionScript_1(this.genericProfileActionJPanel));
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp1;
        HashMap hashMap;
        jtemp1 = StdUtil_getInstance();
        hashMap = jtemp1.createHashMap();
        hashMap.put((GenericProfileActionData_jclinit(), GenericProfileActionData_NAME), this.name);
        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("HashMap: ")), JR_ofString(hashMap.toString())), this, JR_lit("toHashMap()"));
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
      GenericProfileActionScript jtemp2;
        Node node;
        node = ModDomHelper_createNodeWithValueNodes_3_DocumentStringHashMap(document, (GenericProfileActionData_jclinit(), GenericProfileActionData_NAME), this.toHashMap());
        jtemp2 = this.getGenericProfileActionScript();
        node.appendChild(jtemp2.toXmlNode(document));
        return node;
   }
   virtual GenericProfileActionScript getGenericProfileActionScript()
   {
        return this.genericProfileActionScript;
   }
   virtual void setGenericProfileActionScript(GenericProfileActionScript genericProfileActionScript)
   {
        this.genericProfileActionScript = genericProfileActionScript;
   }
};


void GenericProfileAction_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


