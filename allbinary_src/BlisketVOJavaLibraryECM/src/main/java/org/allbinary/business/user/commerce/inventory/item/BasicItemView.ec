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
// package org.allbinary.business.user.commerce.inventory.item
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
import "BasicItemData"
import "ItemInterface"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HashMap"
import "StringUtil"
import "Set"
import "Node"
import "ModDomHelper"
import "Document"

public class BasicItemView : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   BasicItemData basicItemData;
   JObject itemInterface;
   BasicArrayList vector;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_BasicItemView()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   BasicItemView jinit_BasicItemView_2(JObject itemInterface, BasicArrayList vector)
   {
      jinit_JObject_0();
      jfields_BasicItemView();
      {
        this.itemInterface = itemInterface;
        this.vector = vector;
      }
      return this;
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp1;
      StringUtil jtemp2;
      Money jtemp3;
        HashMap hashMap;
        JString EMPTY_STRING;
        StringUtil stringUtil;
        JObject keySet;
        Node node;
        JObject * nameArray;
        int size2;
        Node totalNode;
        int size;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("toXmlNode"));
        }
        hashMap = ((HashMap)((void * (*)(void *))JR_method(this.itemInterface, "toHashMap"))(this.itemInterface));
        jtemp2 = StringUtil_getInstance();
        EMPTY_STRING = jtemp2.EMPTY_STRING;
        hashMap.put(this.basicItemData.IMAGE, EMPTY_STRING);
        stringUtil = StringUtil_getInstance();
        keySet = hashMap.keySet();
        node = document.createElement(this.basicItemData.ITEM);
        nameArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size2 = JR_len(nameArray);
        { int index; for (index = 0; index < size2; index++) {
            JString name;
            JString value;
            name = ((JString)(nameArray[index]));
            value = ((JString)(hashMap.get_(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        jtemp3 = ((Money)((void * (*)(void *))JR_method(this.itemInterface, "getTotal"))(this.itemInterface));
        totalNode = ModDomHelper_createNameValueNodes_3_DocumentStringString(document, this.basicItemData.TOTAL, jtemp3.toString());
        node.appendChild(totalNode);
        size = this.vector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject domNodeInterface;
            Node customNode;
            domNodeInterface = ((JObject)(this.vector.get_(index)));
            customNode = ((Node)((void * (*)(void *, void *))JR_method(domNodeInterface, "toXmlNode"))(domNodeInterface, document));
            node.appendChild(customNode);
        } }
        return node;
   }
   virtual Document toXmlDoc()
   {
        return null;
   }
   virtual JString view()
   {
        return null;
   }
};


void BasicItemView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


