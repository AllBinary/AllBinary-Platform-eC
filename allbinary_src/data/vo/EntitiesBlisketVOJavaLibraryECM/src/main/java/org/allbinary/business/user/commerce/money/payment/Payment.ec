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
// package org.allbinary.business.user.commerce.money.payment
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentInterface"
import "DomNodeInterface"
import "PaymentData"
import "EntryData"
import "SuperCrypt"
import "HashMap"
import "ServletRequest"
import "StringUtil"
import "CreditCardType"
import "StdUtil"
import "ModDomHelper"
import "Node"
import "Document"

public class Payment : JObject
{
public:
   JString name;
   JString expiration;
   JString encryption;
   JString number;
   JString id;
   JString type;
   JString tenderType;
   JString transactionType;
   JString aba;
   JString account;
   JString accountType;
   JString authorizationCode;
   JString checkNumber;
   JString checkType;
   JString driversLicense;
   JString magneticInkCheckReader;
   bool isDefault;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaymentInterface") || !strcmp(jname, "DomNodeInterface") || JObject::jimplements(jname);
   }

   void jfields_Payment()
   {
    this.isDefault = false;
   }
   Payment jinit_Payment_1_HashMap(HashMap payment)
   {
      EntryData jtemp1;
      SuperCrypt jtemp2;
      Integer jtemp3;
      EntryData jtemp4;
      EntryData jtemp5;
      jinit_JObject_0();
      jfields_Payment();
      {
        JString def;
        this.name = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_NAME))));
        this.type = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_TYPE))));
        this.expiration = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_EXPIRATION))));
        jtemp1 = EntryData_getInstance();
        this.encryption = ((JString)(payment.get_(jtemp1.ENCRYPTION)));
        jtemp3 = (Integer { }).jinit_Integer_1_String(this.encryption);
        jtemp2 = (SuperCrypt { }).jinit_SuperCrypt_1(jtemp3.intValue());
        this.number = ((JString)(jtemp2.decrypt(((JString)(payment.get_((PaymentData_jclinit(), PaymentData_NUMBER)))))));
        this.id = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_ID))));
        jtemp4 = EntryData_getInstance();
        def = ((JString)(payment.get_(jtemp4.DEFAULT)));
        jtemp5 = EntryData_getInstance();
        if (def != null && def.compareTo(jtemp5.DEFAULT) == 0) {
            this.isDefault = true;
        } else {
            this.isDefault = false;
        }
        this.tenderType = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_TENDERTYPE))));
        this.transactionType = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_TRANSACTIONTYPE))));
        this.aba = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_ABA))));
        this.account = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_ACCOUNT))));
        this.accountType = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_ACCOUNTTYPE))));
        this.authorizationCode = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_AUTHORIZATIONCODE))));
        this.checkNumber = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_CHECKNUMBER))));
        this.checkType = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_CHECKTYPE))));
        this.driversLicense = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_DRIVERSLICENSE))));
        this.magneticInkCheckReader = ((JString)(payment.get_((PaymentData_jclinit(), PaymentData_MAGNETICINKCHECKREADER))));
      }
      return this;
   }
   Payment jinit_Payment_1_ServletRequest(ServletRequest request)
   {
      jinit_JObject_0();
      jfields_Payment();
      {
        this.name = request.getParameter((PaymentData_jclinit(), PaymentData_NAME));
        this.type = request.getParameter((PaymentData_jclinit(), PaymentData_TYPE));
        this.expiration = request.getParameter((PaymentData_jclinit(), PaymentData_EXPIRATION));
        this.number = request.getParameter((PaymentData_jclinit(), PaymentData_NUMBER));
        this.tenderType = request.getParameter((PaymentData_jclinit(), PaymentData_TENDERTYPE));
        this.transactionType = request.getParameter((PaymentData_jclinit(), PaymentData_TRANSACTIONTYPE));
        this.aba = request.getParameter((PaymentData_jclinit(), PaymentData_ABA));
        this.account = request.getParameter((PaymentData_jclinit(), PaymentData_ACCOUNT));
        this.accountType = request.getParameter((PaymentData_jclinit(), PaymentData_ACCOUNTTYPE));
        this.authorizationCode = request.getParameter((PaymentData_jclinit(), PaymentData_AUTHORIZATIONCODE));
        this.checkNumber = request.getParameter((PaymentData_jclinit(), PaymentData_CHECKNUMBER));
        this.checkType = request.getParameter((PaymentData_jclinit(), PaymentData_CHECKTYPE));
        this.driversLicense = request.getParameter((PaymentData_jclinit(), PaymentData_DRIVERSLICENSE));
        this.magneticInkCheckReader = request.getParameter((PaymentData_jclinit(), PaymentData_MAGNETICINKCHECKREADER));
      }
      return this;
   }
   Payment jinit_Payment_0()
   {
      jinit_JObject_0();
      jfields_Payment();
      {
      }
      return this;
   }
   virtual Boolean isValid()
   {
        StringUtil stringUtil;
        Boolean aFalse;
        stringUtil = StringUtil_getInstance();
        aFalse = false;
        if (this.name == null || this.name.compareTo(stringUtil.EMPTY_STRING) == 0) {
            return aFalse;
        }
        if (this.type == null || this.type.compareTo(stringUtil.EMPTY_STRING) == 0) {
            return aFalse;
        }
        if (this.expiration == null || this.expiration.compareTo(stringUtil.EMPTY_STRING) == 0) {
            return aFalse;
        }
        if (this.number == null || this.number.compareTo(stringUtil.EMPTY_STRING) == 0) {
            return aFalse;
        }
        if (this.number.length() > (CreditCardType_jclinit(), CreditCardType_MAXLEN)) {
            return aFalse;
        }
        return true;
   }
   virtual void setTenderType(JString value)
   {
        this.tenderType = value;
   }
   virtual void setTransactionType(JString value)
   {
        this.transactionType = value;
   }
   virtual void setAuthorizationCode(JString value)
   {
        this.authorizationCode = value;
   }
   virtual void setCheckType(JString value)
   {
        this.checkType = value;
   }
   virtual void setCheckNumber(JString value)
   {
        this.checkNumber = value;
   }
   virtual void setDriversLicense(JString value)
   {
        this.driversLicense = value;
   }
   virtual void setMagneticInkCheckReader(JString value)
   {
        this.magneticInkCheckReader = value;
   }
   virtual void setAba(JString value)
   {
        this.aba = value;
   }
   virtual void setAccountType(JString value)
   {
        this.accountType = value;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setType(JString value)
   {
        this.type = value;
   }
   virtual void setExpiration(JString value)
   {
        this.expiration = value;
   }
   virtual void setNumber(JString value)
   {
        this.number = value;
   }
   virtual JString getId()
   {
        return this.id;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getType()
   {
        return this.type;
   }
   virtual JString getExpiration()
   {
        return this.expiration;
   }
   virtual JString getEncryption()
   {
        return this.encryption;
   }
   virtual JString getNumber()
   {
        return this.number;
   }
   virtual JString getTenderType()
   {
        return this.tenderType;
   }
   virtual JString getTransactionType()
   {
        return this.transactionType;
   }
   virtual JString getAba()
   {
        return this.aba;
   }
   virtual JString getAccount()
   {
        return this.account;
   }
   virtual JString getAccountType()
   {
        return this.accountType;
   }
   virtual JString getAuthorizationCode()
   {
        return this.authorizationCode;
   }
   virtual JString getCheckNumber()
   {
        return this.checkNumber;
   }
   virtual JString getCheckType()
   {
        return this.checkType;
   }
   virtual JString getDriversLicense()
   {
        return this.driversLicense;
   }
   virtual JString getMagneticInkCheckReader()
   {
        return this.magneticInkCheckReader;
   }
   virtual JString getLastFour()
   {
        if (this.number.length() > (PaymentData_jclinit(), PaymentData_MIN) && this.number.length() <= (PaymentData_jclinit(), PaymentData_MAX)) {
            return this.number.substring_1(this.number.length() - 4);
        } else {
            return JR_lit("Invalid #");
        }
   }
   virtual bool isDefault()
   {
        return this.isDefault;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp6;
      EntryData jtemp7;
      StringUtil jtemp8;
      EntryData jtemp9;
      EntryData jtemp10;
        HashMap hashMap;
        jtemp6 = StdUtil_getInstance();
        hashMap = jtemp6.createHashMap();
        hashMap.put((PaymentData_jclinit(), PaymentData_NAME), this.name);
        hashMap.put((PaymentData_jclinit(), PaymentData_TYPE), this.type);
        hashMap.put((PaymentData_jclinit(), PaymentData_EXPIRATION), this.expiration);
        hashMap.put((PaymentData_jclinit(), PaymentData_NUMBER), this.getLastFour());
        hashMap.put((PaymentData_jclinit(), PaymentData_TENDERTYPE), this.tenderType);
        hashMap.put((PaymentData_jclinit(), PaymentData_TRANSACTIONTYPE), this.transactionType);
        hashMap.put((PaymentData_jclinit(), PaymentData_ABA), this.aba);
        hashMap.put((PaymentData_jclinit(), PaymentData_ACCOUNT), this.account);
        hashMap.put((PaymentData_jclinit(), PaymentData_ACCOUNTTYPE), this.accountType);
        hashMap.put((PaymentData_jclinit(), PaymentData_AUTHORIZATIONCODE), this.authorizationCode);
        hashMap.put((PaymentData_jclinit(), PaymentData_CHECKNUMBER), this.checkNumber);
        hashMap.put((PaymentData_jclinit(), PaymentData_DRIVERSLICENSE), this.driversLicense);
        hashMap.put((PaymentData_jclinit(), PaymentData_MAGNETICINKCHECKREADER), this.magneticInkCheckReader);
        if (this.isDefault) {
            jtemp9 = EntryData_getInstance();
            jtemp10 = EntryData_getInstance();
            hashMap.put(jtemp9.DEFAULT, jtemp10.DEFAULT);
        } else {
            jtemp7 = EntryData_getInstance();
            jtemp8 = StringUtil_getInstance();
            hashMap.put(jtemp7.DEFAULT, jtemp8.EMPTY_STRING);
        }
        return hashMap;
   }
   virtual Node toXmlNode(Document document)
   {
        HashMap hashMap;
        Node node;
        hashMap = this.toHashMap();
        node = ModDomHelper_createNameValueNodes_3_DocumentStringHashMap(document, (PaymentData_jclinit(), PaymentData_PAYMENT), hashMap);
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
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JString validationInfo()
   {
        return null;
   }
};


void Payment_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


