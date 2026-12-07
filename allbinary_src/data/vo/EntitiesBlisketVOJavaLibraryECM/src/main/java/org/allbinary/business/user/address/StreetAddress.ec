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
// package org.allbinary.business.user.address
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "DomSearchHelper"
import "StreetAddressData"
import "Node"
import "DomNodeHelper"
import "HttpServletRequest"
import "HashMap"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringUtil"
import "StringMaker"
import "StringValidationUtil"
import "Document"
import "CommonStrings"
import "StdUtil"
import "Set"
import "ModDomHelper"

public class StreetAddress : JObject
{
public:
   LogUtil logUtil;
   JString id;
   JString name;
   JString street;
   JString city;
   JString state;
   JString code;
   JString country;
   bool isDefault;

   void jfields_StreetAddress()
   {
    this.logUtil = LogUtil_getInstance();
    this.isDefault = false;
   }
   StreetAddress jinit_StreetAddress_0()
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
      }
      return this;
   }
   StreetAddress jinit_StreetAddress_1_Node(Node node)
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
        Node nameNode;
        Node streetNode;
        Node cityNode;
        Node stateNode;
        Node codeNode;
        Node countryNode;
        nameNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_NAME), node.getChildNodes());
        this.name = DomNodeHelper_getTextNodeValue_1(nameNode);
        streetNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_STREET), node.getChildNodes());
        this.street = DomNodeHelper_getTextNodeValue_1(streetNode);
        cityNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_CITY), node.getChildNodes());
        this.city = DomNodeHelper_getTextNodeValue_1(cityNode);
        stateNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_STATE), node.getChildNodes());
        this.state = DomNodeHelper_getTextNodeValue_1(stateNode);
        codeNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_CODE), node.getChildNodes());
        this.code = DomNodeHelper_getTextNodeValue_1(codeNode);
        countryNode = DomSearchHelper_getNode((StreetAddressData_jclinit(), StreetAddressData_COUNTRY), node.getChildNodes());
        this.country = DomNodeHelper_getTextNodeValue_1(countryNode);
        this.log();
      }
      return this;
   }
   StreetAddress jinit_StreetAddress_1_StreetAddress(StreetAddress streetAddress)
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
        this.id = streetAddress.getId();
        this.name = streetAddress.getName();
        this.street = streetAddress.getStreet();
        this.city = streetAddress.getCity();
        this.state = streetAddress.getState();
        this.code = streetAddress.getCode();
        this.country = streetAddress.getCountry();
        this.isDefault = streetAddress.isDefault();
        this.log();
      }
      return this;
   }
   StreetAddress jinit_StreetAddress_1_HttpServletRequest(HttpServletRequest request)
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
        this.setId(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_ID)));
        this.setName(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_NAME)));
        this.setStreet(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_STREET)));
        this.setCity(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_CITY)));
        this.setState(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_STATE)));
        this.setCode(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_CODE)));
        this.setCountry(request.getParameter((StreetAddressData_jclinit(), StreetAddressData_COUNTRY)));
        this.log();
      }
      return this;
   }
   StreetAddress jinit_StreetAddress_6(JString name, JString street, JString city, JString state, JString code, JString country)
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
        this.name = name;
        this.street = street;
        this.city = city;
        this.state = state;
        this.code = code;
        this.country = country;
        this.log();
      }
      return this;
   }
   StreetAddress jinit_StreetAddress_1_HashMap(HashMap address)
   {
      jinit_JObject_0();
      jfields_StreetAddress();
      {
        JString def;
        this.id = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_ID))));
        this.name = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_NAME))));
        this.street = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_STREET))));
        this.city = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_CITY))));
        this.state = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_STATE))));
        this.code = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_CODE))));
        this.country = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_COUNTRY))));
        def = ((JString)(address.get_((StreetAddressData_jclinit(), StreetAddressData_DEFAULT))));
        if (def != null && def.compareTo((StreetAddressData_jclinit(), StreetAddressData_DEFAULT)) == 0) {
            this.isDefault = true;
        } else {
            this.isDefault = false;
        }
        this.log();
      }
      return this;
   }
   void log()
   {
      LogConfigTypeFactory jtemp1;
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.SQLLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created Address: \n")), JR_ofObject(this.toHashMap())), this, JR_lit("log"));
        }
   }
   virtual void setId(JString id)
   {
        this.id = id;
   }
   virtual void setName(JString name)
   {
        this.name = name;
   }
   virtual void setStreet(JString value)
   {
        this.street = value;
   }
   virtual void setCity(JString value)
   {
        this.city = value;
   }
   virtual void setState(JString value)
   {
        this.state = value;
   }
   virtual void setCode(JString value)
   {
        this.code = value;
   }
   virtual void setCountry(JString value)
   {
        this.country = value;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getStreet()
   {
        return this.street;
   }
   virtual JString getCity()
   {
        return this.city;
   }
   virtual JString getState()
   {
        return this.state;
   }
   virtual JString getCode()
   {
        return this.code;
   }
   virtual JString getCountry()
   {
        return this.country;
   }
   virtual JString getId()
   {
        return this.id;
   }
   virtual bool isDefault()
   {
        return this.isDefault;
   }
   virtual Boolean isEmpty()
   {
      StringUtil jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
        JString EMPTY_STRING;
        jtemp2 = StringUtil_getInstance();
        EMPTY_STRING = jtemp2.EMPTY_STRING;
        jtemp3 = this.getName();
        jtemp4 = this.getStreet();
        jtemp5 = this.getCity();
        jtemp6 = this.getState();
        jtemp7 = this.getCode();
        jtemp8 = this.getCountry();
        if (this.getName() == null && jtemp3.compareTo(EMPTY_STRING) == 0 && this.getStreet() == null && jtemp4.compareTo(EMPTY_STRING) == 0 && this.getCity() == null && jtemp5.compareTo(EMPTY_STRING) == 0 && this.getState() == null && jtemp6.compareTo(EMPTY_STRING) == 0 && this.getCode() == null && jtemp7.compareTo(EMPTY_STRING) == 0 && this.getCountry() == null && jtemp8.compareTo(EMPTY_STRING) == 0) {
            return true;
        }
        return false;
   }
   virtual Boolean isValid()
   {
      StringUtil jtemp9;
      JString jtemp10;
      JString jtemp11;
      JString jtemp12;
      JString jtemp13;
      JString jtemp14;
      JString jtemp15;
        JString EMPTY_STRING;
        jtemp9 = StringUtil_getInstance();
        EMPTY_STRING = jtemp9.EMPTY_STRING;
        jtemp10 = this.getName();
        jtemp11 = this.getStreet();
        jtemp12 = this.getCity();
        jtemp13 = this.getState();
        jtemp14 = this.getCode();
        jtemp15 = this.getCountry();
        if (this.getName() == null || jtemp10.compareTo(EMPTY_STRING) == 0 || this.getStreet() == null || jtemp11.compareTo(EMPTY_STRING) == 0 || this.getCity() == null || jtemp12.compareTo(EMPTY_STRING) == 0 || this.getState() == null || jtemp13.compareTo(EMPTY_STRING) == 0 || this.getCode() == null || jtemp14.compareTo(EMPTY_STRING) == 0 || this.getCountry() == null || jtemp15.compareTo(EMPTY_STRING) == 0) {
            return false;
        }
        return true;
   }
   virtual JString validationInfo()
   {
        StringMaker stringBuffer;
        StringValidationUtil stringValidationUtil;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        stringBuffer.append(JR_lit("Address Failed To Validate - All fields must contain data.<br></br>"));
        stringValidationUtil = StringValidationUtil_getInstance();
        if (!stringValidationUtil.isValidRequired(this.getName(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid name"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        if (!stringValidationUtil.isValidRequired(this.getStreet(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid street"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        if (!stringValidationUtil.isValidRequired(this.getCity(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid city"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        if (!stringValidationUtil.isValidRequired(this.getState(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid state"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        if (!stringValidationUtil.isValidRequired(this.getCode(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid zipcode"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        if (!stringValidationUtil.isValidRequired(this.getCountry(), (StreetAddressData_jclinit(), StreetAddressData_MIN), (StreetAddressData_jclinit(), StreetAddressData_MAX))) {
            stringBuffer.append(JR_lit("Please enter a valid country"));
            stringBuffer.append(JR_lit("<br></br>"));
        }
        return stringBuffer.toString();
   }
   Document toValidationInfoDoc()
   {
        return null;
   }
   Node toValidationInfoNode(Document document)
   {
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Node node;
            node = document.createElement((StreetAddressData_jclinit(), StreetAddressData_FORM));
            node.appendChild(this.toXmlNode(document));
            { Node jreturnValue = node; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLLOGGINGERROR)) {
                CommonStrings commonStrings;
                commonStrings = CommonStrings_getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, JR_lit("toValidationInfoNode"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp17;
        HashMap hashMap;
        jtemp17 = StdUtil_getInstance();
        hashMap = jtemp17.createHashMap();
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_ID), this.id);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_NAME), this.name);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_STREET), this.street);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_CITY), this.city);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_STATE), this.state);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_CODE), this.code);
        hashMap.put((StreetAddressData_jclinit(), StreetAddressData_COUNTRY), this.country);
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        StringUtil stringUtil;
        HashMap hashMap;
        JObject keySet;
        JObject * keyArray;
        int size;
        Node node;
        stringUtil = StringUtil_getInstance();
        hashMap = this.toHashMap();
        keySet = hashMap.keySet();
        keyArray = ((JObject *)((void * (*)(void *))JR_method(keySet, "toArray"))(keySet));
        size = JR_len(keyArray);
        node = document.createElement((StreetAddressData_jclinit(), StreetAddressData_ADDRESS));
        { int i; for (i = 0; i < size; i++) {
            JString name;
            JString value;
            name = ((JString)(keyArray[i]));
            value = stringUtil.getNonNull(((JString)(hashMap.get_(name))));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, name, value));
        } }
        return node;
   }
};


void StreetAddress_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


