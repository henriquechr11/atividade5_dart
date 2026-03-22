import 'dart:io';

abstract class Pagamento {

double valor;


Pagamento(this.valor);


}

class cartao extends Pagamento{

cartao(double valor) : super(valor);

@override
void pagcartao(valor){


  valor = valor * 1.02;



}


}



class pix extends Pagamento{

pix(double valor) : super(valor);

@override
void pagpix(valor){


return valor = valor * 0.90;



}


}


void main() {


print("digite seu saldo");
double saldo = double.parse(stdin.readByteSync().toString());
print("1- cartao 2-pix");
int escolha = int.parse(stdin.readByteSync().toString());

Pagamento pagamento;

if(escolha == 1 ){
  
pagamento = cartao(saldo);
print("voce esta pagando com cartão o valor total deu $saldo");

}if(escolha ==2 ){

pagamento = pix(saldo);
print("voce esta pagando com pix o valor total deu $saldo");

}else{
  print("escreva um valor valido ");
}



}





