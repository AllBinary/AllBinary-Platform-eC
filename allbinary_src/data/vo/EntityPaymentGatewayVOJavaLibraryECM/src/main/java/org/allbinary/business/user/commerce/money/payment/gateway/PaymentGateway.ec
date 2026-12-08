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
// package org.allbinary.business.user.commerce.money.payment.gateway
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PaymentGatewayInterface"
import "HashMap"
import "StringUtil"
import "StoreFrontData"
import "PaymentGatewayData"
import "EntryData"
import "PaymentData"
import "UserData"
import "StdUtil"
import "SuperCrypt"
import "BasicArrayList"
import "BasicArrayListD"
import "PaymentGatewayPrimaryKey"

public class PaymentGateway : JObject
{
public:
   JString storeName;
   JString name;
   JString enable;
   JString paymentMethod;
   JString mode;
   JString testProtocol;
   JString testServer;
   JString testPort;
   JString testPath;
   JString serverProtocol;
   JString server;
   JString serverPort;
   JString serverPath;
   JString timeout;
   JString userName;
   JString password;
   JString proxyProtocol;
   JString proxyServer;
   JString proxyPort;
   JString proxyPath;
   JString proxyUserName;
   JString proxyPassword;
   JString proxyTimeout;
   JString special1;
   JString special2;
   JString special3;
   JString special4;
   JString special5;
   JString special6;
   JString special7;
   JString special8;
   JString special9;
   JString lastModified;
   JString timeEntered;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "PaymentGatewayInterface") || !strcmp(jname, "TableMappingInterface") || JObject::jimplements(jname);
   }
   PaymentGateway jinit_PaymentGateway_1(HashMap hashMap)
   {
      jinit_JObject_0();
      {
        this.getFormData(hashMap);
      }
      return this;
   }
   virtual void getFormData(HashMap hashMap)
   {
      StoreFrontData jtemp1;
      EntryData jtemp2;
      EntryData jtemp3;
      EntryData jtemp4;
        StringUtil stringUtil;
        JString empty;
        stringUtil = StringUtil_getInstance();
        empty = stringUtil.EMPTY_STRING;
        jtemp1 = StoreFrontData_getInstance();
        this.storeName = ((JString)(hashMap.get_(jtemp1.NAME.toString())));
        this.name = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString())));
        jtemp2 = EntryData_getInstance();
        this.enable = stringUtil.getNonNull(((JString)(hashMap.get_(jtemp2.ENABLE.toString()))));
        this.paymentMethod = stringUtil.getNonNull(((JString)(hashMap.get_((PaymentData_jclinit(), PaymentData_METHOD).toString()))));
        this.mode = stringUtil.getNonNull(((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_MODE).toString()))));
        this.testProtocol = stringUtil.getNonNull(((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPROTOCOL).toString()))));
        this.testServer = stringUtil.getNonNull(((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTSERVER).toString()))));
        this.testPort = stringUtil.getNonNull(((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPORT).toString()))));
        this.testPath = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPATH).toString())));
        if (this.testPath == null) {
            this.testPath = empty;
        }
        this.serverProtocol = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPROTOCOL).toString())));
        if (this.serverProtocol == null) {
            this.serverProtocol = empty;
        }
        this.server = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVER).toString())));
        if (this.server == null) {
            this.server = empty;
        }
        this.serverPort = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPORT).toString())));
        if (this.serverPort == null) {
            this.serverPort = empty;
        }
        this.serverPath = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPATH).toString())));
        if (this.serverPath == null) {
            this.serverPath = empty;
        }
        this.userName = ((JString)(hashMap.get_((UserData_jclinit(), UserData_USERNAME).toString())));
        if (this.userName == null) {
            this.userName = empty;
        }
        this.password = ((JString)(hashMap.get_((UserData_jclinit(), UserData_PASSWORD).toString())));
        if (this.password == null) {
            this.password = empty;
        }
        this.timeout = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_TIMEOUT).toString())));
        if (this.timeout == null) {
            this.timeout = empty;
        }
        this.proxyProtocol = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPROTOCOL).toString())));
        if (this.proxyProtocol == null) {
            this.proxyProtocol = empty;
        }
        this.proxyServer = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYSERVER).toString())));
        if (this.proxyServer == null) {
            this.proxyServer = empty;
        }
        this.proxyPort = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPORT).toString())));
        if (this.proxyPort == null) {
            this.proxyPort = empty;
        }
        this.proxyPath = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPATH).toString())));
        if (this.proxyPath == null) {
            this.proxyPath = empty;
        }
        this.proxyUserName = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYUSERNAME).toString())));
        if (this.proxyUserName == null) {
            this.proxyUserName = empty;
        }
        this.proxyPassword = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPASSWORD).toString())));
        if (this.proxyPassword == null) {
            this.proxyPassword = empty;
        }
        this.proxyTimeout = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYTIMEOUT).toString())));
        if (this.proxyTimeout == null) {
            this.proxyTimeout = empty;
        }
        this.special1 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString())));
        if (this.special1 == null) {
            this.special1 = empty;
        }
        this.special2 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString())));
        if (this.special2 == null) {
            this.special2 = empty;
        }
        this.special3 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString())));
        if (this.special3 == null) {
            this.special3 = empty;
        }
        this.special4 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString())));
        if (this.special4 == null) {
            this.special4 = empty;
        }
        this.special5 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString())));
        if (this.special5 == null) {
            this.special5 = empty;
        }
        this.special6 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString())));
        if (this.special6 == null) {
            this.special6 = empty;
        }
        this.special7 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString())));
        if (this.special7 == null) {
            this.special7 = empty;
        }
        this.special8 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString())));
        if (this.special8 == null) {
            this.special8 = empty;
        }
        this.special9 = ((JString)(hashMap.get_((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL9).toString())));
        if (this.special9 == null) {
            this.special9 = empty;
        }
        jtemp3 = EntryData_getInstance();
        this.lastModified = ((JString)(hashMap.get_(jtemp3.LASTMODIFIED.toString())));
        if (this.lastModified == null) {
            this.lastModified = empty;
        }
        jtemp4 = EntryData_getInstance();
        this.timeEntered = ((JString)(hashMap.get_(jtemp4.TIMECREATED.toString())));
        if (this.timeEntered == null) {
            this.timeEntered = empty;
        }
   }
   virtual JString getStoreName()
   {
        return this.storeName;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JString getEnable()
   {
        return this.enable;
   }
   virtual JString getPaymentMethod()
   {
        return this.paymentMethod;
   }
   virtual JString getMode()
   {
        return this.mode;
   }
   virtual JString getTestProtocol()
   {
        return this.testProtocol;
   }
   virtual JString getTestServer()
   {
        return this.testServer;
   }
   virtual JString getTestPort()
   {
        return this.testPort;
   }
   virtual JString getTestPath()
   {
        return this.testPath;
   }
   virtual JString getServerProtocol()
   {
        return this.serverProtocol;
   }
   virtual JString getServer()
   {
        return this.server;
   }
   virtual JString getServerPort()
   {
        return this.serverPort;
   }
   virtual JString getServerPath()
   {
        return this.serverPath;
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString getPassword()
   {
        return this.password;
   }
   virtual JString getProxyProtocol()
   {
        return this.proxyProtocol;
   }
   virtual JString getProxyServer()
   {
        return this.proxyServer;
   }
   virtual JString getProxyPath()
   {
        return this.proxyPath;
   }
   virtual JString getProxyPort()
   {
        return this.proxyPort;
   }
   virtual JString getProxyUserName()
   {
        return this.proxyUserName;
   }
   virtual JString getProxyPassword()
   {
        return this.proxyPassword;
   }
   virtual JString getTimeout()
   {
        return this.timeout;
   }
   virtual JString getProxyTimeout()
   {
        return this.proxyTimeout;
   }
   virtual JString getSpecial1()
   {
        return this.special1;
   }
   virtual JString getSpecial2()
   {
        return this.special2;
   }
   virtual JString getSpecial3()
   {
        return this.special3;
   }
   virtual JString getSpecial4()
   {
        return this.special4;
   }
   virtual JString getSpecial5()
   {
        return this.special5;
   }
   virtual JString getSpecial6()
   {
        return this.special6;
   }
   virtual JString getSpecial7()
   {
        return this.special7;
   }
   virtual JString getSpecial8()
   {
        return this.special8;
   }
   virtual JString getSpecial9()
   {
        return this.special9;
   }
   virtual JString getLastModified()
   {
        return this.lastModified;
   }
   virtual JString getTimeEntered()
   {
        return this.timeEntered;
   }
   virtual void setEnable(JString value)
   {
        this.enable = value;
   }
   virtual void setStoreName(JString value)
   {
        this.storeName = value;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void setPaymentMethod(JString value)
   {
        this.paymentMethod = value;
   }
   virtual void setMode(JString value)
   {
        this.mode = value;
   }
   virtual void setTestProtocol(JString value)
   {
        this.testProtocol = value;
   }
   virtual void setTestServer(JString value)
   {
        this.testServer = value;
   }
   virtual void setTestPort(JString value)
   {
        this.testPort = value;
   }
   virtual void setTestPath(JString value)
   {
        this.testPath = value;
   }
   virtual void setServerProtocol(JString value)
   {
        this.serverProtocol = value;
   }
   virtual void setServer(JString value)
   {
        this.server = value;
   }
   virtual void setServerPort(JString value)
   {
        this.serverPort = value;
   }
   virtual void setServerPath(JString value)
   {
        this.serverPath = value;
   }
   virtual void setTimeout(JString value)
   {
        this.timeout = value;
   }
   virtual void setUserName(JString value)
   {
        this.userName = value;
   }
   virtual void setPassword(JString value)
   {
        this.password = value;
   }
   virtual void setProxyProtocol(JString value)
   {
        this.proxyProtocol = value;
   }
   virtual void setProxyServer(JString value)
   {
        this.proxyServer = value;
   }
   virtual void setProxyPort(JString value)
   {
        this.proxyPort = value;
   }
   virtual void setProxyPath(JString value)
   {
        this.proxyPath = value;
   }
   virtual void setProxyUserName(JString value)
   {
        this.proxyUserName = value;
   }
   virtual void setProxyPassword(JString value)
   {
        this.proxyPassword = value;
   }
   virtual void setProxyTimeout(JString value)
   {
        this.proxyTimeout = value;
   }
   virtual void setSpecial1(JString value)
   {
        this.special1 = value;
   }
   virtual void setSpecial2(JString value)
   {
        this.special2 = value;
   }
   virtual void setSpecial3(JString value)
   {
        this.special3 = value;
   }
   virtual void setSpecial4(JString value)
   {
        this.special4 = value;
   }
   virtual void setSpecial5(JString value)
   {
        this.special5 = value;
   }
   virtual void setSpecial6(JString value)
   {
        this.special6 = value;
   }
   virtual void setSpecial7(JString value)
   {
        this.special7 = value;
   }
   virtual void setSpecial8(JString value)
   {
        this.special8 = value;
   }
   virtual void setSpecial9(JString value)
   {
        this.special9 = value;
   }
   virtual void setLastModified(JString value)
   {
        this.lastModified = value;
   }
   virtual void setTimeEntered(JString value)
   {
        this.timeEntered = value;
   }
   virtual HashMap toHashMap()
   {
        return this.toHashMap_1(true);
   }
   virtual HashMap toHashMap_1(bool isEncrypted)
   {
      StdUtil jtemp5;
      EntryData jtemp6;
      StoreFrontData jtemp7;
      EntryData jtemp8;
        HashMap paymentGatewayHashMap;
        jtemp5 = StdUtil_getInstance();
        paymentGatewayHashMap = jtemp5.createHashMap();
        jtemp6 = EntryData_getInstance();
        paymentGatewayHashMap.put(jtemp6.ENABLE, this.enable);
        jtemp7 = StoreFrontData_getInstance();
        paymentGatewayHashMap.put(jtemp7.NAME.toString(), this.storeName);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_NAME).toString(), this.getName());
        paymentGatewayHashMap.put((PaymentData_jclinit(), PaymentData_METHOD).toString(), this.paymentMethod);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_MODE).toString(), this.mode);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPROTOCOL).toString(), this.testProtocol);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTSERVER).toString(), this.testServer);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPORT).toString(), this.testPort);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_TESTPATH).toString(), this.testPath);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPROTOCOL).toString(), this.serverProtocol);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVER).toString(), this.server);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPORT).toString(), this.serverPort);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SERVERPATH).toString(), this.serverPath);
        if (isEncrypted) {
            SuperCrypt superCrypt;
            superCrypt = (SuperCrypt { }).jinit_SuperCrypt_1((PaymentGatewayData_jclinit(), PaymentGatewayData_CRYPTNUM));
            paymentGatewayHashMap.put((UserData_jclinit(), UserData_USERNAME).toString(), superCrypt.encrypt(this.userName));
            paymentGatewayHashMap.put((UserData_jclinit(), UserData_PASSWORD).toString(), superCrypt.encrypt(this.password));
        } else {
            paymentGatewayHashMap.put((UserData_jclinit(), UserData_USERNAME).toString(), this.userName);
            paymentGatewayHashMap.put((UserData_jclinit(), UserData_PASSWORD).toString(), this.password);
        }
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_TIMEOUT).toString(), this.timeout);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPROTOCOL).toString(), this.proxyProtocol);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYSERVER).toString(), this.proxyServer);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPORT).toString(), this.proxyPort);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPATH).toString(), this.proxyPath);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYUSERNAME).toString(), this.proxyUserName);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYPASSWORD).toString(), this.proxyPassword);
        paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_PROXYTIMEOUT).toString(), this.proxyTimeout);
        if (isEncrypted) {
            SuperCrypt superCrypt;
            superCrypt = (SuperCrypt { }).jinit_SuperCrypt_1((PaymentGatewayData_jclinit(), PaymentGatewayData_CRYPTNUM));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString(), superCrypt.encrypt(this.special1));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString(), superCrypt.encrypt(this.special2));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString(), superCrypt.encrypt(this.special3));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString(), superCrypt.encrypt(this.special4));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString(), superCrypt.encrypt(this.special5));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString(), superCrypt.encrypt(this.special6));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString(), superCrypt.encrypt(this.special7));
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString(), superCrypt.encrypt(this.special8));
        } else {
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL1).toString(), this.special1);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL2).toString(), this.special2);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL3).toString(), this.special3);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL4).toString(), this.special4);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL5).toString(), this.special5);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL6).toString(), this.special6);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL7).toString(), this.special7);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL8).toString(), this.special8);
            paymentGatewayHashMap.put((PaymentGatewayData_jclinit(), PaymentGatewayData_SPECIAL9).toString(), this.special9);
        }
        jtemp8 = EntryData_getInstance();
        paymentGatewayHashMap.put(jtemp8.LASTMODIFIED.toString(), this.lastModified);
        return paymentGatewayHashMap;
   }
   virtual BasicArrayList toVector()
   {
        return this.toVector_1(true);
   }
   virtual BasicArrayList toVector_1(bool isEncrypted)
   {
        BasicArrayList updateVector;
        updateVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        updateVector.add(this.enable);
        updateVector.add(this.storeName);
        updateVector.add(this.getName());
        updateVector.add(this.paymentMethod);
        updateVector.add(this.mode);
        updateVector.add(this.testProtocol);
        updateVector.add(this.testServer);
        updateVector.add(this.testPort);
        updateVector.add(this.testPath);
        updateVector.add(this.serverProtocol);
        updateVector.add(this.server);
        updateVector.add(this.serverPort);
        updateVector.add(this.serverPath);
        if (isEncrypted) {
            SuperCrypt superCrypt;
            superCrypt = (SuperCrypt { }).jinit_SuperCrypt_1((PaymentGatewayData_jclinit(), PaymentGatewayData_CRYPTNUM));
            updateVector.add(superCrypt.encrypt(this.userName));
            updateVector.add(superCrypt.encrypt(this.password));
        } else {
            updateVector.add(this.userName);
            updateVector.add(this.password);
        }
        updateVector.add(this.timeout);
        updateVector.add(this.proxyProtocol);
        updateVector.add(this.proxyServer);
        updateVector.add(this.proxyPort);
        updateVector.add(this.proxyPath);
        updateVector.add(this.proxyUserName);
        updateVector.add(this.proxyPassword);
        updateVector.add(this.proxyTimeout);
        if (isEncrypted) {
            SuperCrypt superCrypt;
            superCrypt = (SuperCrypt { }).jinit_SuperCrypt_1((PaymentGatewayData_jclinit(), PaymentGatewayData_CRYPTNUM));
            updateVector.add(superCrypt.encrypt(this.special1));
            updateVector.add(superCrypt.encrypt(this.special2));
            updateVector.add(superCrypt.encrypt(this.special3));
            updateVector.add(superCrypt.encrypt(this.special4));
            updateVector.add(superCrypt.encrypt(this.special5));
            updateVector.add(superCrypt.encrypt(this.special6));
            updateVector.add(superCrypt.encrypt(this.special7));
            updateVector.add(superCrypt.encrypt(this.special8));
            updateVector.add(superCrypt.encrypt(this.special9));
        } else {
            updateVector.add(this.special1);
            updateVector.add(this.special2);
            updateVector.add(this.special3);
            updateVector.add(this.special4);
            updateVector.add(this.special5);
            updateVector.add(this.special6);
            updateVector.add(this.special7);
            updateVector.add(this.special8);
            updateVector.add(this.special9);
        }
        return updateVector;
   }
   virtual JObject getKey()
   {
        return ((JObject)((PaymentGatewayPrimaryKey { }).jinit_PaymentGatewayPrimaryKey_2(this.getStoreName(), this.getName())));
   }
};


void PaymentGateway_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


