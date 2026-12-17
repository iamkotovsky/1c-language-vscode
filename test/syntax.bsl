// SYNTAX TEST "source.bsl" "basic BSL constructs"

#Область ПрограммныйИнтерфейс
// <-------- keyword.control.directive.region.bsl
//       ^^^^^^^^^^^^^^^^^^^ entity.name.section.region.bsl

&НаСервере
// <- punctuation.definition.annotation.bsl
//^^^^^^^^ storage.modifier.annotation.bsl
Функция Сумма(Знач А, Б = 0) Экспорт
// <------- storage.type.function.bsl
//      ^^^^^ entity.name.function.bsl
//            ^^^^ storage.modifier.val.bsl
//                 ^ variable.parameter.bsl
//                        ^ constant.numeric.decimal.bsl
//                           ^^^^^^^ storage.modifier.export.bsl
    Если А <> Неопределено И НЕ Б = Истина Тогда
//  ^^^^ keyword.control.bsl
//         ^^ keyword.operator.comparison.bsl
//            ^^^^^^^^^^^^ constant.language.bsl
//                         ^ keyword.operator.logical.bsl
//                           ^^ keyword.operator.logical.bsl
//                                         ^^^^^ keyword.control.bsl
        Возврат А + Б; // комментарий
//      ^^^^^^^ keyword.control.bsl
//                     ^^^^^^^^^^^^^^ comment.line.double-slash.bsl
    КонецЕсли;
    Сообщить(СтрДлина("a""b"));
//  ^^^^^^^^ support.function.bsl
//           ^^^^^^^^ support.function.bsl
//                    ^^^^^^ string.quoted.double.bsl
//                      ^^ constant.character.escape.quote.bsl
    Запрос = Новый Запрос;
//           ^^^^^ keyword.operator.new.bsl
//                 ^^^^^^ entity.name.type.bsl
    Запрос.Выполнить();
//         ^^^^^^^^^ entity.name.function.bsl
    Т = "ВЫБРАТЬ
    |  Поле
//  ^ punctuation.separator.continuation.line.bsl
//    ^^^^ string.quoted.double.bsl
    // между строками
//  ^^^^^^^^^^^^^^^^^ comment.line.double-slash.bsl

    |ИЗ Справочник.Товары";
//                       ^ punctuation.definition.string.end.bsl
//                        ^ punctuation.terminator.statement.bsl
    Д = '20240131235959';
//      ^^^^^^^^^^^^^^^^ constant.other.date.bsl
    Справочники.Товары.НайтиПоКоду("1");
//  ^^^^^^^^^^^ support.class.bsl
//                     ^^^^^^^^^^^ entity.name.function.bsl
    Возврат 0;
КонецФункции
// <------------ storage.type.function.bsl

#Если Сервер Или ТолстыйКлиентОбычноеПриложение Тогда
// <---- keyword.control.directive.conditional.bsl
//    ^^^^^^ constant.language.preprocessor.bsl
//           ^^^ keyword.operator.logical.bsl
//                                              ^^^^^ keyword.control.directive.conditional.bsl
#КонецЕсли
// <---------- keyword.control.directive.bsl

Async Procedure Test(Val Param) Export
// <----- storage.modifier.async.bsl
//    ^^^^^^^^^ storage.type.function.bsl
//              ^^^^ entity.name.function.bsl
    Await DoSomething();
//  ^^^^^ keyword.control.bsl
    Goto ~Label;
//       ^ punctuation.definition.label.bsl
//        ^^^^^ entity.name.label.bsl
EndProcedure

#КонецОбласти
// <------------- keyword.control.directive.bsl
