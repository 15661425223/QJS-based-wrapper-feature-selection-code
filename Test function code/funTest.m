function error = funTest(x,FunName)

error = 0;
switch FunName
    case 'F1'
        for i = 1:length(x)
            error = 418.9829*i-sum(x(1:i).*sin(sqrt(abs(x(1:i)))));
        end
    case 'F2'
        temp1 = exp(-sum((x/15).^10));
        temp2 = -2*exp(-sum(x.^2))*prod(cos(x).^2);
        error = temp1 + temp2;
    case 'F3'
        error = sum(sin(x) + sin(2.*x/3));
    case 'F4'
        error = sum(x.^4 - 16*x.^2 + 5.*x)./2;
    case 'F5'
        error = sum((x - 1).^2 + (x(1) - x.^2).^2);
    case 'F6'
         d = length(x);
        sum1 = 10/d^2;
        L = 1:32;
        prod1 = zeros(1,d);
        for i = 1:d
            temp = 2.^L.*x(i);
            sum2 = d*sum(abs(temp - round(temp))./(2.^L));
            prod1(i) = 1 + sum2;
        end
        prod2 = prod(prod1)^(10/(1.2*d));
        error = sum1*prod2 - sum1;
    case 'F7'
        error = sum(abs(x))*exp(-sum(sin(x.^2)));
    case 'F8'
        error = -sum(sin(5*pi.*x).^6)/length(x);
    
end
end
