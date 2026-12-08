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
// package views.generic.inventory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "CommonPhoneStrings"
import "BasicItemData"
import "InventoryEntityFactory"
import "InventoryEntity"
import "StoreFrontInterface"
import "InventoryColumnUtil"
import "BasicArrayList"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "SearchRequest"
import "ModDomHelper"
import "SearchData"
import "XmlDocumentHelper"
import "TransformDocumentInterface"
import "Node"
import "SearchParams"
import "HashMap"
import "Replace"
import "CommonSeps"
import "StringValidationUtil"
import "StringMaker"
import "Document"
import "TransformStoreDocumentFactory"
import "InventoryData"
import "ItemInterface"
import "BasicItemView"
import "BasicArrayListD"
import "BasketData"
import "StoreTransformer"
import "TransformInfoHttpSearch"
import "TransformInfoInterface"
import "AbeClientInformationInterface"

public class InventorySearchUtil : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   CommonPhoneStrings commonPhoneStrings;
   BasicItemData basicItemData;

   void jfields_InventorySearchUtil()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.commonPhoneStrings = CommonPhoneStrings_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }

   InventorySearchUtil jinit_InventorySearchUtil_0()
   {
      jinit_JObject_0();
      jfields_InventorySearchUtil();
      return this;
   }
   virtual BasicArrayList getBasicItemIdColumn(SearchRequest searchRequest)
   {
      InventoryEntityFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        InventoryEntity inventoryEntityInterface;
        JObject storeFrontInterface;
        InventoryColumnUtil inventorySearchUtil;
        BasicArrayList column;
        BasicArrayList subStoreVector;
        int size;
        jtemp1 = InventoryEntityFactory_getInstance();
        inventoryEntityInterface = jtemp1.getInventoryEntityInstance();
        storeFrontInterface = searchRequest.getStoreFront();
        inventorySearchUtil = InventoryColumnUtil_getInstance();
        column = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, ((JString)((void * (*)(void *))JR_method(storeFrontInterface, "getCategoryPath"))(storeFrontInterface)), this.basicItemData.ID);
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Items Found: ")), JR_ofInt(column.size())), this, JR_lit("search"));
        }
        subStoreVector = ((BasicArrayList)((void * (*)(void *))JR_method(storeFrontInterface, "getSubStores"))(storeFrontInterface));
        size = subStoreVector.size();
        { int index; for (index = 0; index < size; index++) {
            JString subStore;
            BasicArrayList substoreIdColumn;
            subStore = ((JString)(subStoreVector.get_(index)));
            substoreIdColumn = inventorySearchUtil.getColumnWhereLike(inventoryEntityInterface, subStore, this.basicItemData.ID);
            column.addAllList(substoreIdColumn);
        } }
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Number Of Items Found Including SubStores: ")), JR_ofInt(column.size())), this, JR_lit("search"));
        }
        return column;
   }
   JString getNoResults(JObject viewDocumentInterface, Node inventoryNode)
   {
      LogConfigTypeFactory jtemp4;
        JString success;
        inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_TOTAL_NUMBER_PAGES), this.commonPhoneStrings.ZERO));
        inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS), this.commonPhoneStrings.ZERO));
        success = XmlDocumentHelper_toString1(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)));
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.PRODUCTSEARCHLOGGING)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No Results Xml: ")), JR_ofString(success)), this, JR_lit("search"));
        }
        return success;
   }
   virtual JString * search(JObject abeClientInformation, SearchRequest searchRequest, BasicArrayList column)
   {
      InventoryEntityFactory jtemp5;
      Integer jtemp6;
      Integer jtemp7;
      Integer jtemp8;
      Replace jtemp9;
      CommonSeps jtemp10;
      StringValidationUtil jtemp11;
      Document jtemp12;
      Node jtemp13;
      Integer jtemp14;
      BasicItemView jtemp15;
      Integer jtemp16;
      Document jtemp17;
      Node jtemp18;
      Integer jtemp19;
      Integer jtemp20;
      Node jtemp21;
      Integer jtemp22;
      Node jtemp23;
      Integer jtemp24;
      Node jtemp25;
      Node jtemp26;
      StoreTransformer jtemp27;
      StoreTransformer jtemp28;
      LogConfigTypeFactory jtemp29;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            InventoryEntity inventoryEntityInterface;
            SearchParams searchParams;
            int startPage;
            int endPage;
            int pageLength;
            int savedPagesInRange;
            HashMap columnValueHashMap;
            JString keyword;
            StringMaker stringBuffer;
            jtemp5 = InventoryEntityFactory_getInstance();
            inventoryEntityInterface = jtemp5.getInventoryEntityInstance();
            searchParams = searchRequest.getParams();
            jtemp6 = searchParams.getStartPageInt();
            startPage = jtemp6.intValue();
            jtemp7 = searchParams.getEndPageInt();
            endPage = jtemp7.intValue();
            jtemp8 = searchParams.getLengthInt();
            pageLength = jtemp8.intValue();
            savedPagesInRange = 0;
            columnValueHashMap = searchParams.get_();
            jtemp10 = CommonSeps_getInstance();
            jtemp9 = (Replace { }).jinit_Replace_2_StringString(JR_lit("-"), jtemp10.SPACE);
            keyword = jtemp9.all(((JString)(columnValueHashMap.get_(this.basicItemData.KEYWORDS))));
            jtemp11 = StringValidationUtil_getInstance();
            if (jtemp11.isEmpty(keyword)) {
                { JString * jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            }
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (startPage >= 0) {
                int MAXPAGES;
                JString * productListingPages;
                Document * documents;
                Node * inventoryNodes;
                int lastPage;
                int numberOfResultsOnCurrentPage;
                int numberOfResults;
                JObject viewDocumentInterface;
                Node inventoryNode;
                int currentPage;
                int size;
                if (pageLength == 0) {
                    pageLength = (SearchData_jclinit(), SearchData_DEFAULT_PAGE_LENGTH);
                }
                MAXPAGES = 100;
                productListingPages = ((JString *) JR_newArray(sizeof(JString), MAXPAGES));
                documents = ((Document *) JR_newArray(sizeof(Document), MAXPAGES));
                inventoryNodes = ((Node *) JR_newArray(sizeof(Node), MAXPAGES));
                keyword = keyword.toUpperCase();
                lastPage = -1;
                numberOfResultsOnCurrentPage = 0;
                numberOfResults = 0;
                viewDocumentInterface = TransformStoreDocumentFactory_getInstance1(searchRequest);
                jtemp12 = ((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface));
                inventoryNode = jtemp12.createElement((InventoryData_jclinit(), InventoryData_INVENTORY));
                jtemp13 = ((Node)((void * (*)(void *))JR_method(viewDocumentInterface, "getBaseNode"))(viewDocumentInterface));
                jtemp13.appendChild(inventoryNode);
                jtemp14 = (Integer { }).jinit_Integer_1(startPage);
                inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_PAGE), jtemp14.toString()));
                if (searchRequest.getFileBaseName() != null) {
                    inventoryNode.appendChild(searchRequest.getFileBaseNameNode(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface))));
                }
                currentPage = -1;
                size = column.size();
                { int index; for (index = 0; index < size; index++) {
                    JString product;
                    JObject itemInterface;
                    JString keywords;
                    product = JString_copy(((JString)(column.get_(index))));
                    itemInterface = inventoryEntityInterface.getItem(product);
                    keywords = ((JString)((void * (*)(void *))JR_method(itemInterface, "getKeywords"))(itemInterface));
                    keywords = keywords.toUpperCase();
                    if (keywords.indexOf_1(keyword) != -1) {
                        if (currentPage + 1 >= startPage && currentPage + 1 <= endPage) {
                            Node itemNode;
                            jtemp15 = (BasicItemView { }).jinit_BasicItemView_2(itemInterface, (BasicArrayListD { }).jinit_BasicArrayListD_0());
                            itemNode = jtemp15.toXmlNode(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)));
                            itemNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (BasketData_jclinit(), BasketData_ITEMTOTALINBASKET), this.commonPhoneStrings.ONE));
                            inventoryNode.appendChild(itemNode.cloneNode(true));
                        }
                        currentPage = ((numberOfResults + 1) / pageLength) - 1;
                        numberOfResultsOnCurrentPage++;
                        if (lastPage < currentPage) {
                            if (currentPage >= startPage && currentPage <= endPage) {
                                jtemp16 = (Integer { }).jinit_Integer_1(numberOfResultsOnCurrentPage);
                                inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE), jtemp16.toString()));
                                documents[currentPage] = ((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface));
                                inventoryNodes[currentPage] = inventoryNode;
                                savedPagesInRange++;
                                viewDocumentInterface = TransformStoreDocumentFactory_getInstance1(searchRequest);
                                jtemp17 = ((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface));
                                inventoryNode = jtemp17.createElement((InventoryData_jclinit(), InventoryData_INVENTORY));
                                jtemp18 = ((Node)((void * (*)(void *))JR_method(viewDocumentInterface, "getBaseNode"))(viewDocumentInterface));
                                jtemp18.appendChild(inventoryNode);
                                jtemp19 = (Integer { }).jinit_Integer_1(currentPage + 1);
                                inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_PAGE), jtemp19.toString()));
                                if (searchRequest.getFileBaseName() != null) {
                                    inventoryNode.appendChild(searchRequest.getFileBaseNameNode(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface))));
                                }
                            }
                            lastPage = currentPage;
                            numberOfResultsOnCurrentPage = 0;
                        }
                        numberOfResults++;
                        if (lastPage >= MAXPAGES - 1) {
                            break;
                        }
                    }
                } }
                if (numberOfResultsOnCurrentPage > 0 && (currentPage + 1 >= startPage && currentPage + 1 <= endPage)) {
                    jtemp20 = (Integer { }).jinit_Integer_1(numberOfResultsOnCurrentPage - 1);
                    inventoryNode.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface)), (SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE), jtemp20.toString()));
                    documents[lastPage + 1] = ((Document)((void * (*)(void *))JR_method(viewDocumentInterface, "getDoc"))(viewDocumentInterface));
                    inventoryNodes[lastPage + 1] = inventoryNode;
                    savedPagesInRange++;
                }
                if (numberOfResultsOnCurrentPage > 0) {
                    lastPage++;
                }
                if (endPage > MAXPAGES - 1) {
                    endPage = MAXPAGES - 1;
                }
                { int index; for (index = startPage; index <= endPage; index++) {
                    if (index <= lastPage) {
                        Document tempDocument;
                        JString success;
                        tempDocument = documents[index];
                        jtemp22 = (Integer { }).jinit_Integer_1(lastPage + 1);
                        jtemp21 = inventoryNodes[index];
                        jtemp21.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(tempDocument, (SearchData_jclinit(), SearchData_TOTAL_NUMBER_PAGES), jtemp22.toString()));
                        jtemp24 = (Integer { }).jinit_Integer_1(numberOfResults);
                        jtemp23 = inventoryNodes[index];
                        jtemp23.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(tempDocument, (SearchData_jclinit(), SearchData_TOTAL_NUMBER_ITEMS), jtemp24.toString()));
                        { int pageIndex; for (pageIndex = 0; pageIndex <= lastPage; pageIndex++) {
                            stringBuffer.delete_(0, stringBuffer.length());
                            stringBuffer.append(searchRequest.getFileBaseName());
                            if (stringBuffer.length() > 0) {
                                if (pageIndex != 0) {
                                    stringBuffer.append(JR_ofInt(pageIndex));
                                }
                                jtemp26 = inventoryNodes[index];
                                jtemp26.appendChild(ModDomHelper_createNameValueNodes_4_DocumentStringStringString(tempDocument, (SearchData_jclinit(), SearchData_PAGE_INFO), JR_ofInt(pageIndex), stringBuffer.toString()));
                            } else {
                                jtemp25 = inventoryNodes[index];
                                jtemp25.appendChild(ModDomHelper_createNameValueNodes_4_DocumentStringStringString(tempDocument, (SearchData_jclinit(), SearchData_PAGE_INFO), JR_ofInt(pageIndex), (SearchData_jclinit(), SearchData_SEARCH)));
                            }
                        } }
                        success = XmlDocumentHelper_toString1(tempDocument);
                        jtemp27 = (StoreTransformer { }).jinit_StoreTransformer_2(abeClientInformation, ((JObject)((TransformInfoHttpSearch { }).jinit_TransformInfoHttpSearch_1(searchRequest))));
                        productListingPages[index] = jtemp27.translate(success);
                    }
                } }
                if (savedPagesInRange == 0) {
                    JString result;
                    result = this.getNoResults(viewDocumentInterface, inventoryNode);
                    jtemp28 = (StoreTransformer { }).jinit_StoreTransformer_2(abeClientInformation, (TransformInfoHttpSearch { }).jinit_TransformInfoHttpSearch_1(searchRequest));
                    productListingPages[0] = jtemp28.translate(result);
                }
                { JString * jreturnValue = productListingPages; JR_pop(&jtry1); return jreturnValue; }
            } else {
                { JString * jreturnValue = null; JR_pop(&jtry1); return jreturnValue; }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp29 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp29.PRODUCTSEARCHLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("search"), e);
            }
            return null;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

InventorySearchUtil InventorySearchUtil_instance;

void InventorySearchUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   InventorySearchUtil_instance = (InventorySearchUtil { }).jinit_InventorySearchUtil_0();
}

InventorySearchUtil InventorySearchUtil_getInstance()
{
        return (InventorySearchUtil_jclinit(), InventorySearchUtil_instance);
}


